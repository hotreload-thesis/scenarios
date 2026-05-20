// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Beer-Lambert extinction helpers.

#ifndef VOLUMETRIC_EXTINCTION_GLSL_
#define VOLUMETRIC_EXTINCTION_GLSL_

#include "../core/math.glsl"

vec3  vol_beer_lambert(vec3 sigma, float dist) { return exp(-sigma * max(dist, 0.0)); }
float vol_extinction(float density, float scale) { return max(density * scale, 0.0); }

#endif // VOLUMETRIC_EXTINCTION_GLSL_
