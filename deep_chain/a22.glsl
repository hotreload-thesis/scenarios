#include "a23.glsl"

float chain_a22(vec2 uv, float t) {
    return chain_a23(uv, t) + sin(t + uv.x * float(22 + 1)) * 0.01;
}
