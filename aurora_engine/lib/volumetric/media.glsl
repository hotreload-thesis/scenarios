// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Participating-media integration combining fog + atmospheric transmittance.

#ifndef VOLUMETRIC_MEDIA_GLSL_
#define VOLUMETRIC_MEDIA_GLSL_

#include "fog.glsl"
#include "../atmosphere/transmittance.glsl"

vec3 vol_participating_media(vec3 ro, vec3 rd, vec3 sceneColor, vec3 fogColor, vec3 sunDir, float dist) {
    float fog = vol_height_fog(ro, rd, dist, 0.04, 0.25);
    vec3  Tr  = atm_transmittance(max(ro.y, 0.0) * 0.001, max(rd.y, 0.05), max(dist, 0.1) * 0.01);
    vec3  inscatter = fogColor * fog * mix(0.6, 1.0, max(dot(rd, sunDir), 0.0));
    return mix(sceneColor, inscatter, fog) * mix(vec3(1.0), Tr, 0.25);
}

#endif // VOLUMETRIC_MEDIA_GLSL_
