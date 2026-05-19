// Clearcoat lobe (thin dielectric layer over the base).

#ifndef BRDF_CLEARCOAT_GLSL_
#define BRDF_CLEARCOAT_GLSL_

#include "specular.glsl"
#include "fresnel.glsl"

float brdf_clearcoat(float nl, float nv, float nh, float vh, float ccRough) {
    float a = max(ccRough * ccRough, 1.0e-3);
    float D = brdf_d_ggx(nh, a);
    float V = brdf_v_smith_ggx_correlated(nl, nv, a);
    float F = brdf_f_schlick90(0.04, 1.0, vh);
    return D * V * F;
}

#endif // BRDF_CLEARCOAT_GLSL_
