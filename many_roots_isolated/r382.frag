#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "priv382.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r382(0.0)); }
