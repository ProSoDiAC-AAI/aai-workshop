"""Shared helpers for the Agentic AI labs (fraud and security operations scenario)."""

def fmt(n):
    """Thousands separators: 4850 -> '4,850'; 249.99 -> '249.99'."""
    n = float(n)
    return f"{int(n):,}" if n == int(n) else f"{n:,.2f}"
