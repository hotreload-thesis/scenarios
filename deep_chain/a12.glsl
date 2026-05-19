#include "a13.glsl"

float chain_a12(vec2 uv, float t) {
    return chain_a13(uv, t) + sin(t + uv.x * float(12 + 1)) * 0.01;
}
