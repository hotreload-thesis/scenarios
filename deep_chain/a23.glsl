#include "a24.glsl"

float chain_a23(vec2 uv, float t) {
    return chain_a24(uv, t) + sin(t + uv.x * float(23 + 1)) * 0.01;
}
