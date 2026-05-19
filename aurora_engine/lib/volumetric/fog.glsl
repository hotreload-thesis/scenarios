// Height fog + noisy ground fog.

#ifndef VOLUMETRIC_FOG_GLSL_
#define VOLUMETRIC_FOG_GLSL_

#include "../noise/fbm.glsl"
#include "extinction.glsl"

float vol_height_fog(vec3 ro, vec3 rd, float dist, float density, float falloff) {
    float a = ro.y, b = ro.y + rd.y * dist;
    float fa = exp(-falloff * a), fb = exp(-falloff * b);
    float integral = abs(rd.y) > 1.0e-3 ? (fa - fb) / (falloff * rd.y) : fa * dist;
    return 1.0 - exp(-density * integral);
}
float vol_noise_fog(vec3 p, float t) {
    return core_saturate(0.5 + 0.5 * nz_fbm3(p * 0.5 + vec3(0.0, t * 0.05, 0.0), 4));
}

#endif // VOLUMETRIC_FOG_GLSL_
