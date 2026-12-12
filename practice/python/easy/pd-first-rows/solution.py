# Xom Data · Peek at the first few rows
# Problem: https://xomdata.com/practice/pd-first-rows
# Solved: 2026-12-12

import pandas as pd


def first_rows(table, n):
    return table.head(n)
