# Xom Data · Count words in a paragraph
# Problem: https://xomdata.com/practice/py-word-count
# Solved: 2026-12-12

def count_words(sentence):
    if sentence is None:      # tương đương NULL trong Python là None
        return 0
    return len(sentence.split())
