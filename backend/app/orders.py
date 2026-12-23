"""Order API helpers."""


def order_total(items):
    return sum(item["price"] * item["quantity"] for item in items)
# tweak
