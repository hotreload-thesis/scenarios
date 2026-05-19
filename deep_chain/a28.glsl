#include "a29.glsl"

float chain_a28(vec2 uv, float t) {
    return chain_a29(uv, t) + sin(t + uv.x * float(28 + 1)) * 0.01;
}
