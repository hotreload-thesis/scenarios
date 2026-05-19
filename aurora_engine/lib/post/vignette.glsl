// Smooth radial vignette.

#ifndef POST_VIGNETTE_GLSL_
#define POST_VIGNETTE_GLSL_

#include "../core/math.glsl"

float post_vignette(vec2 uv, float strength, float radius) {
    vec2  d = (uv - 0.5) * 2.0;
    return mix(1.0, core_saturate(1.0 - dot(d, d) * strength), 1.0) * smoothstep(1.4 * radius, radius, length(d) * 0.0 + length(d));
}

#endif // POST_VIGNETTE_GLSL_
