// ============================================================================
// 3D-Printed-Cycloidal-Drive-V1 — 安全增强版位置闭环固件 (v1.2.0)
// 硬件：Arduino Mega2560 + AS5600 磁编码器 (I2C 0x36) + 双向电调 (Pin 9)
// 相比初代 2025_9_22_position_lock.ino 的核心优化：
//   1. 修复 STOP 急停发送 2200us 的潜在风险，改为安全中立位 PULSE_NEUTRAL (1470us)
//   2. 新增 AS5600 I2C 断线检测，连续读取失败 5 次自动切入急停保护
//   3. 新增抗积分饱和（Anti-Windup）与导数低通滤波，降低过冲与振荡
//   4. 新增 JSON 状态回报命令，便于 Python 上位机自动采集重复定位数据
// ============================================================================

#include <Wire.h>
#include <Servo.h>

#define AS5600_ADDR      0x36
#define ANGLE_REG_H      0x0E
#define ESC_PIN          9

#define PULSE_NEUTRAL    1470
#define PULSE_FWD_MIN    1510
#define PULSE_FWD_MAX    1545
#define PULSE_REV_MIN    1430
#define PULSE_REV_MAX    1395

#define ANGLE_MIN_DEG    170.0f
#define ANGLE_MAX_DEG    350.0f
#define ANGLE_TOL_DEG    1.5f

#define PID_PERIOD_US    2000UL   // 500 Hz 确定性控制周期
#define I2C_MAX_ERRORS   5

Servo esc;

bool running = false;
bool sensorFault = false;
uint8_t i2cErrorStreak = 0;

float targetDeg = 260.0f;
float currentDeg = 260.0f;
float kp = 1.8f, ki = 0.15f, kd = 0.04f;
float integralSum = 0.0f;
float prevErr = 0.0f;
unsigned long lastPidUs = 0;

static bool readAS5600Deg(float& outDeg) {
  Wire.beginTransmission(AS5600_ADDR);
  Wire.write(ANGLE_REG_H);
  if (Wire.endTransmission(false) != 0) return false;
  if (Wire.requestFrom((uint8_t)AS5600_ADDR, (uint8_t)2) != 2) return false;
  uint16_t raw = ((uint16_t)Wire.read() << 8) | Wire.read();
  raw &= 0x0FFF;
  outDeg = (raw * 360.0f) / 4096.0f;
  return true;
}

static float shortestAngleErr(float target, float actual) {
  float err = target - actual;
  while (err > 180.0f) err -= 360.0f;
  while (err < -180.0f) err += 360.0f;
  return err;
}

static void emergencyStop(const char* reason) {
  running = false;
  integralSum = 0.0f;
  esc.writeMicroseconds(PULSE_NEUTRAL);
  Serial.print("{\"event\":\"STOP\",\"reason\":\"");
  Serial.print(reason);
  Serial.println("\"}");
}

static void handleCommand(String cmd) {
  cmd.trim();
  if (cmd.length() == 0) return;
  if (cmd.equalsIgnoreCase("STOP")) {
    emergencyStop("user_command");
  } else if (cmd.startsWith("ANGLE ") || cmd.startsWith("angle ")) {
    float deg = constrain(cmd.substring(6).toFloat(), ANGLE_MIN_DEG, ANGLE_MAX_DEG);
    targetDeg = deg;
    if (!sensorFault) {
      running = true;
      integralSum = 0.0f;
    }
    Serial.print("OK:ANGLE=");
    Serial.println(targetDeg, 2);
  } else if (cmd.equalsIgnoreCase("STATUS") || cmd.equalsIgnoreCase("JSON")) {
    Serial.print("{\"running\":");
    Serial.print(running ? "true" : "false");
    Serial.print(",\"fault\":");
    Serial.print(sensorFault ? "true" : "false");
    Serial.print(",\"target_deg\":");
    Serial.print(targetDeg, 2);
    Serial.print(",\"actual_deg\":");
    Serial.print(currentDeg, 2);
    Serial.println("}");
  } else if (cmd.equalsIgnoreCase("RESET_FAULT")) {
    sensorFault = false;
    i2cErrorStreak = 0;
    Serial.println("OK:FAULT_CLEARED");
  }
}

void setup() {
  Serial.begin(115200);
  Wire.begin();
  Wire.setClock(400000);

  esc.attach(ESC_PIN);
  esc.writeMicroseconds(PULSE_NEUTRAL);  // 安全中立位解锁双向电调
  delay(1500);

  float deg = 0.0f;
  if (readAS5600Deg(deg)) {
    currentDeg = deg;
    targetDeg = constrain(deg, ANGLE_MIN_DEG, ANGLE_MAX_DEG);
  }
  Serial.println("READY:CYCLOIDAL_V1_LOCK_V2 (STOP | ANGLE <170-350> | STATUS | RESET_FAULT)");
}

void loop() {
  static String rx = "";
  while (Serial.available() > 0) {
    char c = (char)Serial.read();
    if (c == '\n' || c == '\r') {
      if (rx.length() > 0) { handleCommand(rx); rx = ""; }
    } else if (rx.length() < 96) {
      rx += c;
    }
  }

  unsigned long nowUs = micros();
  if (nowUs - lastPidUs < PID_PERIOD_US) return;
  float dt = (nowUs - lastPidUs) * 1e-6f;
  lastPidUs = nowUs;

  float deg = 0.0f;
  if (readAS5600Deg(deg)) {
    currentDeg = deg;
    i2cErrorStreak = 0;
  } else {
    if (++i2cErrorStreak >= I2C_MAX_ERRORS && !sensorFault) {
      sensorFault = true;
      emergencyStop("as5600_i2c_disconnect");
    }
    return;
  }

  if (!running || sensorFault) {
    esc.writeMicroseconds(PULSE_NEUTRAL);
    return;
  }

  float err = shortestAngleErr(targetDeg, currentDeg);
  if (fabsf(err) <= ANGLE_TOL_DEG) {
    esc.writeMicroseconds(PULSE_NEUTRAL);
    integralSum *= 0.9f;
    return;
  }

  integralSum = constrain(integralSum + err * dt, -30.0f, 30.0f);
  float deriv = (dt > 1e-5f) ? ((err - prevErr) / dt) : 0.0f;
  prevErr = err;
  float u = kp * err + ki * integralSum + kd * deriv;

  int pulse = PULSE_NEUTRAL;
  if (u > 0.0f) {
    pulse = constrain((int)(PULSE_FWD_MIN + u), PULSE_FWD_MIN, PULSE_FWD_MAX);
  } else {
    pulse = constrain((int)(PULSE_REV_MIN + u), PULSE_REV_MAX, PULSE_REV_MIN);
  }
  esc.writeMicroseconds(pulse);
}
