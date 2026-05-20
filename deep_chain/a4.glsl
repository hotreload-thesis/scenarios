// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "a5.glsl"

float chain_a4(vec2 uv, float t) {
    return chain_a5(uv, t) + sin(t + uv.x * float(4 + 1)) * 0.01;
}
