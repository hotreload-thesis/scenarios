#include "a2.glsl"

float chain_a1(vec2 uv, float t) {
    return chain_a2(uv, t) + sin(t + uv.x * float(1 + 1)) * 0.01;
}
