"""Exact fixed-instance search using the checked 1/19 endpoint criterion."""

import argparse
from fractions import Fraction


def endpoint_search(speeds):
    """Return a witness, its anchoring speed, and probes used."""
    speeds = sorted(set(speeds))
    if not speeds or speeds[0] <= 0:
        raise ValueError("speeds must be a nonempty list of positive integers")
    probes = 0
    for anchor in speeds:
        denominator = 19 * anchor
        for lap in range(anchor):
            numerator = 19 * lap + 1
            probes += 1
            if all(
                denominator <= 19 * (numerator * speed % denominator) <= 18 * denominator
                for speed in speeds
            ):
                return Fraction(numerator, denominator), anchor, probes
    return None, None, probes


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("start", type=int, help="first of fourteen consecutive speeds")
    parser.add_argument("extra", type=int, nargs=4, help="four positive integer extra speeds")
    options = parser.parse_args()
    if options.start <= 0 or min(options.extra) <= 0:
        parser.error("all speeds must be positive")
    speeds = [*range(options.start, options.start + 14), *options.extra]
    time, anchor, probes = endpoint_search(speeds)
    if time is None:
        print(f"No witness at 1/19 after {probes} endpoint probes")
        return
    clearance = min(min((time * v) % 1, 1 - (time * v) % 1) for v in speeds)
    print(f"t={time}, clearance={clearance}, anchor={anchor}, probes={probes}")


if __name__ == "__main__":
    main()
