#include "a8.glsl"

float chain_a7(vec2 uv, float t) {
    return chain_a8(uv, t) + sin(t + uv.x * float(7 + 1)) * 0.01;
}
