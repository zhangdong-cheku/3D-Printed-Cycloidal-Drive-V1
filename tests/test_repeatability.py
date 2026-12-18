import sys
from pathlib import Path

EXP_DIR = Path(__file__).resolve().parents[1] / "experiments" / "repeatability"
sys.path.insert(0, str(EXP_DIR))
from analyze_repeatability import analyze_dataset


def test_real_dataset_metrics():
    summary = analyze_dataset(EXP_DIR / "data.xlsx")
    assert summary.sample_count == 120
    assert -2.0 < summary.angle_diff_mean_deg < 0.0
    assert 0.1 < summary.angle_diff_std_deg < 1.5
    assert summary.angle_diff_3sigma_deg > summary.angle_diff_std_deg
    assert len(summary.per_start_angle) >= 4
