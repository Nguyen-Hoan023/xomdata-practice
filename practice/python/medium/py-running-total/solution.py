# Xom Data · Cumulative total by day
# Problem: https://xomdata.com/practice/py-running-total
# Solved: 2026-12-12

def running_total(numbers):
    result = []
    total = 0
    for x in numbers:
        total += x
        result.append(total)
    return result
