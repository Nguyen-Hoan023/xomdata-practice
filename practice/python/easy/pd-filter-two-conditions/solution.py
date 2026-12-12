# Xom Data · Large orders from one sales channel
# Problem: https://xomdata.com/practice/pd-filter-two-conditions
# Solved: 2026-12-12

import pandas as pd


def channel_orders(orders, channel, min_amount):
    dk = (orders['amount'] >= min_amount) & (orders['channel'] == channel)
    return orders[dk]
