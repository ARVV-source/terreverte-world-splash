#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 ARVV-source
# SPDX-License-Identifier: GPL-3.0-or-later
"""Draws package/contents/splash/images/background.png: pixel soil, from random numbers only."""
import pathlib
import random
import struct
import zlib

WIDTH, HEIGHT = 320, 180
SOIL = [(30, 21, 13), (36, 26, 17), (42, 30, 20), (49, 35, 23), (24, 17, 11), (38, 34, 31)]
WEIGHTS = [30, 28, 20, 9, 10, 3]

random.seed(23)
pixels = [[random.choices(SOIL, WEIGHTS)[0] for _ in range(WIDTH)] for _ in range(HEIGHT)]
for y in range(HEIGHT):  # some grains are two or three pixels long
    for x in range(1, WIDTH):
        if random.random() < 0.38:
            pixels[y][x] = pixels[y][x - 1]


def chunk(kind, data):
    return struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data))


raw = b"".join(b"\0" + bytes(c for p in row for c in p) for row in pixels)
target = pathlib.Path(__file__).parent.parent / "package/contents/splash/images/background.png"
target.write_bytes(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">2I5B", WIDTH, HEIGHT, 8, 2, 0, 0, 0))
                   + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))
