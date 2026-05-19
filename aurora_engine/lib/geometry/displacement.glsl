// Procedural vertex displacement along the normal.

#ifndef GEOMETRY_DISPLACEMENT_GLSL_
#define GEOMETRY_DISPLACEMENT_GLSL_

#include "../noise/fbm.glsl"
#include "transforms.glsl"

vec3 geo_displace(vec3 p, vec3 n, float amt, float freq, float t) {
    float h = nz_fbm3(p * freq + vec3(0.0, 0.0, t * 0.1), 5);
    return p + n * amt * h;
}

#endif // GEOMETRY_DISPLACEMENT_GLSL_
