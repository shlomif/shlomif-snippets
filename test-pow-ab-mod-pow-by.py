#! /usr/bin/env python3
# -*- coding: utf-8 -*-
# vim:fenc=utf-8
#
# Copyright © 2025 Shlomi Fish < https://www.shlomifish.org/ >
#
# Licensed under the terms of the MIT license.

"""

For a, b, natural numbers, is res ever equal to 3:

<< res = pow(a, b, pow(b, a)) >>

?

(python 3 notation for mudolar exponentiaton: ((a ** b) % (b ** a)) .)

"""

import sys

se = set()


def ff(a, b):
    res = pow(a, b, pow(b, a))
    return res


def f(s):
    for a in range(1, s):
        b = s - a
        assert b >= 1
        res = ff(a, b)
        se.add(res)
#         print(res)


def g():
    print(ff(2, 1093))
    sys.exit()


def check(pivot, s):
    """docstring for check"""
    for a in range(1, s):
        b = s - a
        res = ff(a, b)
        if res == pivot:
            return True
    return False


if False:
    s = 2
    while True:
        f(s)
        s += 1
        print(sorted(se))
else:
    pivot = 1
    while True:
        s = 1
        while not check(pivot, s):
            if not s & (512 - 1):
                print("Reached {} ; sum={}".format(pivot, s), flush=True)
            s += 1
        print("Reached {}".format(pivot), flush=True)
        pivot += 1
