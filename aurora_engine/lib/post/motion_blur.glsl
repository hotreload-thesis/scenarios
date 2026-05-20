// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Velocity-vector motion blur accumulation weight.

#ifndef POST_MOTION_BLUR_GLSL_
#define POST_MOTION_BLUR_GLSL_

#include "../core/sampling.glsl"

float post_motion_weight(int i, int taps) { return 1.0 - abs(float(i) / float(max(taps - 1, 1)) - 0.5) * 2.0; }
vec2  post_motion_offset(vec2 velocity, int i, int taps) {
    return velocity * (float(i) / float(max(taps - 1, 1)) - 0.5);
}

#endif // POST_MOTION_BLUR_GLSL_
