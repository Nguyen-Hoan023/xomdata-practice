# Xom Data · Count the orders that missed the promise
# Problem: https://xomdata.com/practice/pd-count-matching
# Solved: 2026-12-12

import pandas as pd


def late_count(orders, promised_days):
    mask = orders["delivery_days"] > promised_days
    return int(mask.sum())
