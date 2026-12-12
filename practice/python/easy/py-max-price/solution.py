# Xom Data · Highest price in the list
# Problem: https://xomdata.com/practice/py-max-price
# Solved: 2026-12-12

def highest_price(prices):
        maxnum = 0
        for i in prices:
            if i  > maxnum:
                maxnum = i
        return maxnum
