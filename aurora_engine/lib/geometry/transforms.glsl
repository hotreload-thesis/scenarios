// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Vertex transforms: object spin, billboard, normal handling.

#ifndef GEOMETRY_TRANSFORMS_GLSL_
#define GEOMETRY_TRANSFORMS_GLSL_

#include "../core/math.glsl"
#include "../core/quaternion.glsl"

vec3 geo_spin(vec3 p, float t)        { return core_quat_rotate(core_quat_axis_angle(vec3(0.3, 1.0, 0.1), t), p); }
vec3 geo_billboard(vec2 corner, vec3 right, vec3 up) { return corner.x * right + corner.y * up; }
vec3 geo_object_normal(vec3 p)        { return core_safe_normalize(p); }

#endif // GEOMETRY_TRANSFORMS_GLSL_
