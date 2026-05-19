#include "a12.glsl"

float chain_a11(vec2 uv, float t) {
    return chain_a12(uv, t) + sin(t + uv.x * float(11 + 1)) * 0.01;
}
