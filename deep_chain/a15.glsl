#include "a16.glsl"

float chain_a15(vec2 uv, float t) {
    return chain_a16(uv, t) + sin(t + uv.x * float(15 + 1)) * 0.01;
}
