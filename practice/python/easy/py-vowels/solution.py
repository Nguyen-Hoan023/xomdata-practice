# Xom Data · Count vowels in a name
# Problem: https://xomdata.com/practice/py-vowels
# Solved: 2026-12-12

def count_vowels(name):
    count = 0
    for ch in name.lower():
        if ch in "aeiou":
            count += 1
    return count
