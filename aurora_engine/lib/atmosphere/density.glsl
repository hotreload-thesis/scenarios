// Atmospheric density profiles vs. altitude.

#ifndef ATMOSPHERE_DENSITY_GLSL_
#define ATMOSPHERE_DENSITY_GLSL_

#include "../core/math.glsl"

float atm_density_rayleigh(float h) { return exp(-max(h, 0.0) / 8.0); }
float atm_density_mie(float h)      { return exp(-max(h, 0.0) / 1.2); }
float atm_density_ozone(float h)    { return max(0.0, 1.0 - abs(h - 25.0) / 15.0); }

#endif // ATMOSPHERE_DENSITY_GLSL_
