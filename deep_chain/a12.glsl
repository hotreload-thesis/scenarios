// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "a13.glsl"

float chain_a12(vec2 uv, float t) {
    return chain_a13(uv, t) + sin(t + uv.x * float(12 + 1)) * 0.01;
}
