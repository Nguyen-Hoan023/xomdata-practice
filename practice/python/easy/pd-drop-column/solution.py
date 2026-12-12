# Xom Data · Remove a column that must not leave the company
# Problem: https://xomdata.com/practice/pd-drop-column
# Solved: 2026-12-12

import pandas as pd
def drop_column(table, column):
    return table.drop(columns=column, errors="ignore")
