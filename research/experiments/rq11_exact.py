#!/usr/bin/env python3
"""Deterministic exact-prefix controls for Normality RQ-11 (stdlib only)."""
from __future__ import annotations

import argparse
import hashlib
import json
import math
import platform
from fractions import Fraction
from pathlib import Path


def certified_digits(lower: Fraction, upper: Fraction, base: int, n: int) -> str:
    """Return n fractional base digits if [lower, upper] certifies one prefix."""
    scale = base**n
    lo = (lower * scale).numerator // (lower * scale).denominator
    hi_value = upper * scale
    hi = (hi_value.numerator + hi_value.denominator - 1) // hi_value.denominator
    if hi - lo > 1:
        raise ArithmeticError("interval is too wide to certify the requested prefix")
    # An upper endpoint on a radix boundary is harmless only if the interval is
    # known to be open there. Use a strict ceiling convention and reject ambiguity.
    if hi == lo + 1 and hi_value.denominator == 1:
        raise ArithmeticError("certification interval touches a radix boundary")
    value = lo
    alphabet = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    out = ["0"] * n
    for i in range(n - 1, -1, -1):
        value, digit = divmod(value, base)
        out[i] = alphabet[digit]
    return "".join(out)


def stoneham_prefix(base: int, n: int) -> str:
    # alpha_(2,3) = sum_{j>=1} 1/(3^j 2^(3^j)); the same number is
    # evaluated in base 2 or base 6. Tail after J is < 2 * 2^(-3^(J+1)).
    j = 1
    while True:
        tail = Fraction(2, 2 ** (3 ** (j + 1)))
        if tail * base**n < 1:
            break
        j += 1
    partial = sum((Fraction(1, 3**r * 2 ** (3**r)) for r in range(1, j + 1)), Fraction())
    return certified_digits(partial, partial + tail, base, n)


def liouville_decimal_prefix(n: int) -> str:
    # L = sum_{j>=1} 10^(-j!). The omitted tail is less than
    # 2*10^(-(J+1)!), since successive exponents differ by at least 1.
    j = 1
    while True:
        tail = Fraction(2, 10 ** (math.factorial(j + 1)))
        if tail * 10**n < 1:
            break
        j += 1
    partial = sum((Fraction(1, 10 ** math.factorial(r)) for r in range(1, j + 1)), Fraction())
    return certified_digits(partial, partial + tail, 10, n)


def primes_decimal_prefix(n: int) -> str:
    out, candidate = [], 2
    while sum(map(len, out)) < n:
        if all(candidate % d for d in range(2, math.isqrt(candidate) + 1)):
            out.append(str(candidate))
        candidate += 1
    return "".join(out)[:n]


def champernowne_decimal_prefix(n: int) -> str:
    out, value = [], 1
    size = 0
    while size < n:
        token = str(value)
        out.append(token)
        size += len(token)
        value += 1
    return "".join(out)[:n]


def counts(digits: str, base: int, k: int) -> dict:
    starts = max(0, len(digits) - k + 1)
    tally = {}
    for i in range(starts):
        word = digits[i:i+k]
        tally[word] = tally.get(word, 0) + 1
    total_variation = 0.5 * sum(abs(tally.get(_word(i, k, base), 0) / starts - base**(-k))
                                for i in range(base**k)) if starts else None
    entropy = -sum((c / starts) * math.log(c / starts, base) for c in tally.values()) if starts else None
    return {"k": k, "starts": starts, "observed_words": len(tally),
            "total_variation_from_uniform": total_variation,
            "entropy_per_symbol_in_base_units": entropy / k if entropy is not None else None}


def quantized_orbit_discrepancy(digits: str, base: int, resolution: int) -> dict:
    """Empirical star discrepancy of prefix-quantized shift-orbit points."""
    q = base**resolution
    points = []
    for start in range(max(0, len(digits) - resolution + 1)):
        value = 0
        for char in digits[start:start + resolution]:
            value = value * base + int(char, 36)
        points.append(value / q)
    points.sort()
    n = len(points)
    if n == 0:
        return {"points": 0, "resolution_digits": resolution, "star_discrepancy": None}
    discrepancy = max(max((i + 1) / n - x, x - i / n) for i, x in enumerate(points))
    return {"points": n, "resolution_digits": resolution,
            "quantization_error_per_point_below": 1 / q,
            "star_discrepancy": discrepancy,
            "warning": "computed on finite prefix-quantized orbit points, not exact infinite orbits"}


def _word(value: int, k: int, base: int) -> str:
    alphabet = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    chars = ["0"] * k
    for i in range(k - 1, -1, -1):
        value, digit = divmod(value, base)
        chars[i] = alphabet[digit]
    return "".join(chars)


def build(n: int) -> dict:
    data = {
        "rational_1_over_3_base10": ("3" * n, 10, "exact periodic expansion 0.333..."),
        "simple_normal_periodic_base10": (("0123456789" * ((n + 9)//10))[:n], 10, "periodic digits 0123456789"),
        "liouville_base10": (liouville_decimal_prefix(n), 10, "certified interval for sum 10^(-j!)"),
        "champernowne_base10": (champernowne_decimal_prefix(n), 10, "ordinary positive integers concatenated"),
        "prime_concatenation_base10": (primes_decimal_prefix(n), 10, "ordinary primes concatenated"),
        "stoneham_alpha_2_3_base2": (stoneham_prefix(2, n), 2, "certified interval for Stoneham series"),
        "stoneham_alpha_2_3_base6": (stoneham_prefix(6, n), 6, "same certified real evaluated in base six"),
    }
    rows = []
    for name, (digits, base, method) in data.items():
        rows.append({"name": name, "base": base, "digits": len(digits), "generator": method,
                     "sha256_digits": hashlib.sha256(digits.encode("ascii")).hexdigest(),
                     "prefix": digits[:min(64, n)],
                     "metrics": [counts(digits, base, k) for k in (1, 2, 3)],
                     "orbit_discrepancy": quantized_orbit_discrepancy(digits, base, min(8, n // 2))})
    return {"schema": "normality-rq11-v1", "digits_per_control": n,
            "python": platform.python_version(), "arithmetic": "Python fractions.Fraction for certified series prefixes",
            "interpretation": "Finite-prefix diagnostics only; no limiting claim follows.", "controls": rows}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--digits", type=int, default=512)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if args.digits < 16:
        parser.error("--digits must be at least 16")
    result = build(args.digits)
    rendered = json.dumps(result, indent=2, sort_keys=True) + "\n"
    if args.output:
        args.output.write_text(rendered, encoding="utf-8")
    else:
        print(rendered, end="")


if __name__ == "__main__":
    main()
