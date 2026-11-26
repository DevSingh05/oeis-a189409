#!/usr/bin/env python3
"""A189409: a(n) = (p_1 p_2 ... p_n)^2 + 1.  OEIS (J. M. Campbell, 2011): "It is unknown whether or
not numbers in this sequence are always squarefree."   Answer: NO.  29^2 divides a(9).
Pure integer arithmetic, no libraries."""
primes = [2, 3, 5, 7, 11, 13, 17, 19, 23]
P = 1
for p in primes: P *= p
a9 = P * P + 1
assert P == 223092870 and a9 == 49770428644836901
assert a9 % (29 * 29) == 0
assert a9 == 29 * 29 * 53 * 1116604864937
# why: P = 800 (mod 841) and 800^2 + 1 = 640001 = 841 * 761
assert P % 841 == 800 and 800 * 800 + 1 == 841 * 761
print("a(9) =", a9, "= 29^2 * 53 * 1116604864937  ->  not squarefree")
