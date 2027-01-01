#!/usr/bin/env python3
"""Pure-stdlib Livak 2^-ddCt qPCR fold-change check (MIT License)."""
import csv
import math
import statistics
import sys


def compute_ddct(rows):
    ctrl_dcts = []
    trt_dcts = []
    for r in rows:
        dct = float(r["target_ct"]) - float(r["ref_ct"])
        grp = r["group"].strip().lower()
        if grp == "control":
            ctrl_dcts.append(dct)
        elif grp == "treated":
            trt_dcts.append(dct)
    if not ctrl_dcts or not trt_dcts:
        raise ValueError("Need both 'control' and 'treated' rows.")
    mean_ctrl = statistics.fmean(ctrl_dcts)
    mean_trt = statistics.fmean(trt_dcts)
    ddct = mean_trt - mean_ctrl
    fold = 2 ** (-ddct)
    sd_trt = statistics.stdev(trt_dcts) if len(trt_dcts) > 1 else 0.0
    return {
        "n_control": len(ctrl_dcts),
        "n_treated": len(trt_dcts),
        "mean_dct_control": round(mean_ctrl, 4),
        "mean_dct_treated": round(mean_trt, 4),
        "ddct": round(ddct, 4),
        "fold_change": round(fold, 4),
        "range_low_1sd": round(2 ** (-(ddct + sd_trt)), 4),
        "range_high_1sd": round(2 ** (-(ddct - sd_trt)), 4),
    }


def main():
    path = sys.argv[1] if len(sys.argv) > 1 else "data/livak2001_qpcr_demo.csv"
    with open(path, newline="", encoding="utf-8") as f:
        res = compute_ddct(list(csv.DictReader(f)))
    for k, v in res.items():
        print(f"{k}: {v}")


if __name__ == "__main__":
    main()
