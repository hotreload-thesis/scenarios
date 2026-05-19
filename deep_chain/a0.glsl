#include "a1.glsl"

float chain_a0(vec2 uv, float t) {
    return chain_a1(uv, t) + sin(t + uv.x * float(0 + 1)) * 0.01;
}
