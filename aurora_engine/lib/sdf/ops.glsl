// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// SDF combinators (smooth union / subtract / intersect / shells).

#ifndef SDF_OPS_GLSL_
#define SDF_OPS_GLSL_

#include "primitives.glsl"

float sdf_union(float a, float b)       { return min(a, b); }
float sdf_subtract(float a, float b)    { return max(a, -b); }
float sdf_intersect(float a, float b)   { return max(a, b); }
float sdf_smin(float a, float b, float k) { return core_smooth_min(a, b, k); }
float sdf_smax(float a, float b, float k) { return -core_smooth_min(-a, -b, k); }
float sdf_round(float d, float r)       { return d - r; }
float sdf_onion(float d, float thick)   { return abs(d) - thick; }

#endif // SDF_OPS_GLSL_
