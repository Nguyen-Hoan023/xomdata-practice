# Xom Data · Second largest value
# Problem: https://xomdata.com/practice/py-second-largest
# Solved: 2026-12-12

def second_largest(numbers):
    unique = set(numbers)
    if len(unique) < 2:
        return None
    ordered = sorted(unique, reverse=True)
    return ordered[1]
