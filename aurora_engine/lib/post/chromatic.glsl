// Lateral chromatic aberration (per-channel UV offset toward the edge).

#ifndef POST_CHROMATIC_GLSL_
#define POST_CHROMATIC_GLSL_

#include "../color/spaces.glsl"

vec3 post_chromatic_offsets(vec2 uv, float amt) {
    vec2 dir = uv - 0.5;
    float r = dot(dir, dir);
    return vec3(-amt, 0.0, amt) * r;   // red/green/blue radial shifts
}
vec3 post_chromatic_apply(vec3 sceneR, vec3 sceneG, vec3 sceneB) {
    return vec3(sceneR.r, sceneG.g, sceneB.b);
}

#endif // POST_CHROMATIC_GLSL_
