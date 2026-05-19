// The post pipeline: bloom -> grade -> tonemap -> vignette -> chromatic -> grain.

#ifndef POST_COMPOSITE_GLSL_
#define POST_COMPOSITE_GLSL_

#include "bloom.glsl"
#include "dof.glsl"
#include "motion_blur.glsl"
#include "chromatic.glsl"
#include "grain.glsl"
#include "vignette.glsl"
#include "lens.glsl"
#include "../color/tonemap.glsl"
#include "../color/grading.glsl"

vec3 post_composite(vec3 hdr, vec2 uv, vec2 frag, float t) {
    vec3 bloom = post_bloom_threshold(hdr, 1.0);
    vec3 c     = post_bloom_combine(hdr, bloom, 0.35);

    c = col_grade_cinematic(c);
    c = col_tonemap_aces(c);

    // a touch of chromatic aberration toward the edges
    vec3 off = post_chromatic_offsets(uv, 0.004);
    c *= mix(vec3(1.0), 1.0 + off.rgb * 4.0, 0.5);

    c *= post_vignette(uv, 0.55, 0.95);
    c  = post_film_grain(c, frag, t, 0.03);
    return c;
}

#endif // POST_COMPOSITE_GLSL_
