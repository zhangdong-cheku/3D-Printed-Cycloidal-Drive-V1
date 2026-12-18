"""Stdlib-only repeatability dataset analyzer for 3D-Printed Cycloidal Drive V1.

Reads `experiments/repeatability/data.xlsx` without external dependencies and
computes overall & per-start-angle accuracy, standard deviation, 3-sigma band,
and RMSE metrics, optionally emitting a JSON report.
"""

from __future__ import annotations

import argparse
import json
import math
import statistics
import xml.etree.ElementTree as ET
import zipfile
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Dict, List


@dataclass
class RepeatabilitySummary:
    sample_count: int
    angle_diff_mean_deg: float
    angle_diff_std_deg: float
    angle_diff_rmse_deg: float
    angle_diff_3sigma_deg: float
    angle_diff_min_deg: float
    angle_diff_max_deg: float
    dial_error_mean: float
    dial_error_std: float
    per_start_angle: Dict[str, Dict[str, float]]


def load_xlsx_rows(xlsx_path: str | Path) -> List[List[str]]:
    """Read first worksheet of an .xlsx file using Python standard library only."""
    ns = {"s": "http://schemas.openxmlformats.org/spreadsheetml/2006/main"}
    with zipfile.ZipFile(xlsx_path, "r") as zf:
        shared: List[str] = []
        if "xl/sharedStrings.xml" in zf.namelist():
            root = ET.fromstring(zf.read("xl/sharedStrings.xml"))
            for si in root.findall("s:si", ns):
                shared.append("".join(t.text or "" for t in si.findall(".//s:t", ns)))
        sheet = ET.fromstring(zf.read("xl/worksheets/sheet1.xml"))
        rows: List[List[str]] = []
        for row in sheet.findall(".//s:sheetData/s:row", ns):
            vals: List[str] = []
            for cell in row.findall("s:c", ns):
                ctype = cell.attrib.get("t")
                v = cell.find("s:v", ns)
                if ctype == "s" and v is not None and v.text is not None:
                    vals.append(shared[int(v.text)])
                elif v is not None and v.text is not None:
                    vals.append(v.text)
                else:
                    vals.append("")
            if any(x.strip() for x in vals):
                rows.append(vals)
        return rows


def analyze_dataset(xlsx_path: str | Path) -> RepeatabilitySummary:
    rows = load_xlsx_rows(xlsx_path)
    if len(rows) < 2:
        raise ValueError("Dataset contains no measurement rows")

    diffs: List[float] = []
    dial_errs: List[float] = []
    grouped: Dict[str, List[float]] = {}

    for row in rows[1:]:
        if len(row) < 4:
            continue
        start_deg = float(row[0])
        target_deg = float(row[1])
        final_deg = float(row[2])
        dial_err = float(row[3])
        diff = final_deg - target_deg
        diffs.append(diff)
        dial_errs.append(dial_err)
        grouped.setdefault(f"{start_deg:.0f}", []).append(diff)

    std_diff = statistics.stdev(diffs)
    rmse = math.sqrt(sum(d * d for d in diffs) / len(diffs))
    per_start = {
        k: {
            "n": len(v),
            "mean_deg": round(statistics.mean(v), 4),
            "std_deg": round(statistics.stdev(v), 4) if len(v) > 1 else 0.0,
        }
        for k, v in sorted(grouped.items(), key=lambda kv: float(kv[0]))
    }

    return RepeatabilitySummary(
        sample_count=len(diffs),
        angle_diff_mean_deg=round(statistics.mean(diffs), 4),
        angle_diff_std_deg=round(std_diff, 4),
        angle_diff_rmse_deg=round(rmse, 4),
        angle_diff_3sigma_deg=round(3.0 * std_diff, 4),
        angle_diff_min_deg=round(min(diffs), 4),
        angle_diff_max_deg=round(max(diffs), 4),
        dial_error_mean=round(statistics.mean(dial_errs), 4),
        dial_error_std=round(statistics.stdev(dial_errs), 4),
        per_start_angle=per_start,
    )


def main() -> None:
    default_xlsx = Path(__file__).resolve().parent / "data.xlsx"
    parser = argparse.ArgumentParser(description="Analyze Cycloidal Drive V1 repeatability data")
    parser.add_argument("--xlsx", type=Path, default=default_xlsx)
    parser.add_argument("--json-out", type=Path, default=None)
    args = parser.parse_args()
    summary = analyze_dataset(args.xlsx)
    payload = json.dumps(asdict(summary), ensure_ascii=False, indent=2)
    if args.json_out:
        args.json_out.write_text(payload + "\n", encoding="utf-8")
    print(payload)


if __name__ == "__main__":
    main()
