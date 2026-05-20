// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Color grading: lift/gamma/gain, contrast, saturation, white balance.

#ifndef COLOR_GRADING_GLSL_
#define COLOR_GRADING_GLSL_

#include "spaces.glsl"
#include "tonemap.glsl"

vec3 col_lift_gamma_gain(vec3 c, vec3 lift, vec3 gamma, vec3 gain) {
    c = c * gain + lift;
    return pow(max(c, 0.0), 1.0 / max(gamma, CORE_EPS));
}
vec3 col_contrast(vec3 c, float k)   { return (c - 0.5) * k + 0.5; }
vec3 col_saturation(vec3 c, float s) { return mix(vec3(core_luminance(c)), c, s); }
vec3 col_white_balance(vec3 c, float temp, float tint) {
    return c * vec3(1.0 + temp, 1.0 + 0.5 * tint, 1.0 - temp);
}
vec3 col_grade_cinematic(vec3 c) {
    c = col_white_balance(c, 0.06, -0.03);
    c = col_contrast(c, 1.08);
    c = col_saturation(c, 1.12);
    return col_tonemap_aces(c);
}

#endif // COLOR_GRADING_GLSL_
