// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Scattering phase functions (Rayleigh / Mie / Henyey-Greenstein).

#ifndef ATMOSPHERE_PHASE_GLSL_
#define ATMOSPHERE_PHASE_GLSL_

#include "../core/constants.glsl"

float atm_rayleigh_phase(float cosT) { return 3.0 / (16.0 * CORE_PI) * (1.0 + cosT * cosT); }
float atm_hg_phase(float cosT, float g) {
    float g2 = g * g;
    return (1.0 - g2) / (4.0 * CORE_PI * pow(1.0 + g2 - 2.0 * g * cosT, 1.5));
}
float atm_mie_phase(float cosT, float g) {
    return mix(atm_hg_phase(cosT, g), atm_hg_phase(cosT, -0.15), 0.4);
}

#endif // ATMOSPHERE_PHASE_GLSL_
