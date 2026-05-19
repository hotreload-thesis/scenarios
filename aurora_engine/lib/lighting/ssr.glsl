// Screen-space reflection stand-in (tints a reflected analytic env).

#ifndef LIGHTING_SSR_GLSL_
#define LIGHTING_SSR_GLSL_

#include "../core/sampling.glsl"
#include "../color/spaces.glsl"

vec3 lit_ssr(vec3 n, vec3 v, vec3 baseColor, float rough) {
    vec3  r    = reflect(-v, n);
    float fade = core_saturate(1.0 - rough * 1.5);
    vec3  env  = col_srgb_to_linear(vec3(0.5, 0.6, 0.8) + 0.3 * r);
    return mix(baseColor, env, fade * 0.25);
}

#endif // LIGHTING_SSR_GLSL_
