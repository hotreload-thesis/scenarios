// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Single + cheap multiple-scattering sky radiance.

#ifndef ATMOSPHERE_MULTISCATTER_GLSL_
#define ATMOSPHERE_MULTISCATTER_GLSL_

#include "transmittance.glsl"
#include "phase.glsl"

vec3 atm_sky_radiance(vec3 rayDir, vec3 sunDir) {
    const vec3 betaR = vec3(5.8e-3, 13.5e-3, 33.1e-3);
    float cosT  = dot(rayDir, sunDir);
    float pR    = atm_rayleigh_phase(cosT);
    float pM    = atm_mie_phase(cosT, 0.76);
    vec3  Tr    = atm_transmittance(0.5, max(sunDir.y, 0.05), 24.0);
    vec3  single = betaR * pR * 40.0 + vec3(pM) * 8.0;
    vec3  multi  = betaR * 6.0;        // crude isotropic multi-scatter floor
    return (single + multi) * Tr;
}

#endif // ATMOSPHERE_MULTISCATTER_GLSL_
