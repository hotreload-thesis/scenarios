// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// wide_tree level-1 node 0
#include "l2_0_0.glsl"
#include "l2_0_1.glsl"
#include "l2_0_2.glsl"

float wide_l1_0(vec2 uv, float t) {
    return wide_l2_0_0(uv, t)
         + wide_l2_0_1(uv, t)
         + wide_l2_0_2(uv, t);
}
