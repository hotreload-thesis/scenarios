#include "a15.glsl"

float chain_a14(vec2 uv, float t) {
    return chain_a15(uv, t) + sin(t + uv.x * float(14 + 1)) * 0.01;
}
