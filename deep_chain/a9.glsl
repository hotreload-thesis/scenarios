// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "a10.glsl"

float chain_a9(vec2 uv, float t) {
    return chain_a10(uv, t) + sin(t + uv.x * float(9 + 1)) * 0.01;
}
