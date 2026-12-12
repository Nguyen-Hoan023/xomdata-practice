# Xom Data · Payments at or above a minimum
# Problem: https://xomdata.com/practice/pd-filter-threshold
# Solved: 2026-12-12

import pandas as pd


def big_payments(payments, min_amount):
    đk = payments['amount'] >= min_amount
    return payments[đk]
