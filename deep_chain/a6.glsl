#include "a7.glsl"

float chain_a6(vec2 uv, float t) {
    return chain_a7(uv, t) + sin(t + uv.x * float(6 + 1)) * 0.01;
}
