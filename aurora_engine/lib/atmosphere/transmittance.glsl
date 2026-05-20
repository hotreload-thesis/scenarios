// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Optical-depth integral -> transmittance along a ray.

#ifndef ATMOSPHERE_TRANSMITTANCE_GLSL_
#define ATMOSPHERE_TRANSMITTANCE_GLSL_

#include "density.glsl"
#include "phase.glsl"

vec3 atm_transmittance(float altKm, float cosZenith, float lengthKm) {
    const vec3 betaR = vec3(5.8e-3, 13.5e-3, 33.1e-3);
    const vec3 betaM = vec3(4.0e-3);
    float steps = 6.0;
    float dt    = lengthKm / steps;
    float odR = 0.0, odM = 0.0;
    for (int i = 0; i < 6; ++i) {
        float h = altKm + (float(i) + 0.5) * dt * max(cosZenith, 0.05);
        odR += atm_density_rayleigh(h) * dt;
        odM += atm_density_mie(h)      * dt;
    }
    return exp(-(betaR * odR + betaM * 1.1 * odM));
}

#endif // ATMOSPHERE_TRANSMITTANCE_GLSL_
