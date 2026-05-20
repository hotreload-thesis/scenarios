// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "a14.glsl"

float chain_a13(vec2 uv, float t) {
    return chain_a14(uv, t) + sin(t + uv.x * float(13 + 1)) * 0.01;
}
