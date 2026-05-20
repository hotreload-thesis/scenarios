// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Final post: lens distortion -> composite pipeline -> flare.

#ifndef SCENE_POST_PASS_GLSL_
#define SCENE_POST_PASS_GLSL_

#include "../post/composite.glsl"
#include "../post/lens.glsl"

vec3 scene_post(vec3 hdr, vec2 uv, float t) {
    vec2 frag = uv * vec2(1280.0, 720.0);   // synthetic fragcoord for grain/dither
    vec3 c    = post_composite(hdr, uv, frag, t);
    c += post_lens_flare(uv, vec2(0.7, 0.65), vec3(1.0, 0.85, 0.6));
    return c;
}

#endif // SCENE_POST_PASS_GLSL_
