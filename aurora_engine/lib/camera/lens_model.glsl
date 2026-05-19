// Camera lens models: pinhole + fisheye ray generation.

#ifndef CAMERA_LENS_MODEL_GLSL_
#define CAMERA_LENS_MODEL_GLSL_

#include "../core/math.glsl"
#include "../core/quaternion.glsl"

vec3 cam_pinhole_ray(vec2 ndc, vec3 fwd, vec3 right, vec3 up, float fovTan) {
    return core_safe_normalize(fwd + (ndc.x * right + ndc.y * up) * fovTan);
}
vec3 cam_fisheye_ray(vec2 ndc, vec3 fwd, vec3 right, vec3 up) {
    float r = length(ndc);
    float theta = r * CORE_HALF_PI;
    vec2 dir2d = r > CORE_EPS ? ndc / r : vec2(1.0, 0.0);
    return core_safe_normalize(fwd * cos(theta) + (dir2d.x * right + dir2d.y * up) * sin(theta));
}

#endif // CAMERA_LENS_MODEL_GLSL_
