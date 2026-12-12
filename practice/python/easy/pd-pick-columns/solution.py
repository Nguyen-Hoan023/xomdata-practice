# Xom Data · Trim the table down for a report
# Problem: https://xomdata.com/practice/pd-pick-columns
# Solved: 2026-12-12

import pandas as pd


def pick_columns(table, columns):
    return table[columns]
