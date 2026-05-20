// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "a12.glsl"

float chain_a11(vec2 uv, float t) {
    return chain_a12(uv, t) + sin(t + uv.x * float(11 + 1)) * 0.01;
}
