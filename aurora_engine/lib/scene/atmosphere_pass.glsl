// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Sky + clouds + aurora + stars, plus distance fog / godrays applied to the scene.

#ifndef SCENE_ATMOSPHERE_PASS_GLSL_
#define SCENE_ATMOSPHERE_PASS_GLSL_

#include "../atmosphere/sky.glsl"
#include "../atmosphere/clouds.glsl"
#include "../atmosphere/aurora.glsl"
#include "../atmosphere/stars.glsl"
#include "../volumetric/media.glsl"
#include "../volumetric/godrays.glsl"

vec3 scene_sun_dir(float t) { return core_safe_normalize(vec3(cos(t * 0.2) * 0.6, 0.35 + 0.2 * sin(t * 0.13), sin(t * 0.2) * 0.6)); }
vec3 scene_sky_color(vec3 rd, float t) {
    vec3 sunDir = scene_sun_dir(t);
    vec3 sky    = atm_sky(rd, sunDir);
    sky += atm_starfield(rd, t);
    sky += atm_aurora(rd, t);
    vec4 cl = atm_clouds(rd * 4.0 + vec3(0.0, 2.0, 0.0), rd, sunDir, t);
    return mix(sky, cl.rgb, cl.a);
}
vec3 scene_apply_volumetrics(vec3 color, vec3 ro, vec3 rd, float dist, float t) {
    vec3 sunDir = scene_sun_dir(t);
    vec3 fogCol = atm_sky(rd, sunDir) * 0.6;
    vec3 c = vol_participating_media(ro, rd, color, fogCol, sunDir, dist);
    c += vol_godrays(ro, rd, sunDir, min(dist, 16.0)) * col_blackbody(5200.0) * 0.15;
    return c;
}

#endif // SCENE_ATMOSPHERE_PASS_GLSL_
