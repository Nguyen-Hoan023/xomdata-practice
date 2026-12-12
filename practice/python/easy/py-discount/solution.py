# Xom Data · Compute price after discount
# Problem: https://xomdata.com/practice/py-discount
# Solved: 2026-12-12

def final_price(price, percent):
    discount = price * percent / 100
    result = price -discount
    return result
