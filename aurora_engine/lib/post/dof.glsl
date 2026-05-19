// Depth-of-field circle-of-confusion + bokeh weight.

#ifndef POST_DOF_GLSL_
#define POST_DOF_GLSL_

#include "../core/sampling.glsl"

float post_coc(float depth, float focusDist, float aperture) {
    return clamp(aperture * abs(depth - focusDist) / max(depth, CORE_EPS), 0.0, 1.0);
}
float post_bokeh_weight(vec2 offset, float coc) {
    float r = length(offset) / max(coc, CORE_EPS);
    return smoothstep(1.0, 0.8, r);
}

#endif // POST_DOF_GLSL_
