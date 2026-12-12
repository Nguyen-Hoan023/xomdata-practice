# Xom Data · The best-selling products
# Problem: https://xomdata.com/practice/pd-sort-top-n
# Solved: 2026-12-12

import pandas as pd

def top_products(products, n):
    ordered = products.sort_values(by=["sold", "name"], ascending=[False, True])
    return ordered.head(n).reset_index(drop=True)
