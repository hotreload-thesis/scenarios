// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef NO_OP_EDIT_SHARED_GLSL
#define NO_OP_EDIT_SHARED_GLSL

// Shared by every r{i}.frag root in this scenario. The benchmark rewrites
// this file with the *same bytes* on each iteration (mtime moves, content
// does not) to simulate a "Cmd+S without changes" / revert event.
float noop_shared_wave(vec2 uv, float t) {
    return sin(t + uv.x * 6.28318) * 0.5 + cos(uv.y * 3.14159) * 0.25;
}

vec3 noop_shared_tint(float k) {
    return vec3(0.5) + vec3(0.5) * cos(6.28318 * (k + vec3(0.0, 0.33, 0.67)));
}

#endif // NO_OP_EDIT_SHARED_GLSL
