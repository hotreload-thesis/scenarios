// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "a23.glsl"

float chain_a22(vec2 uv, float t) {
    return chain_a23(uv, t) + sin(t + uv.x * float(22 + 1)) * 0.01;
}
