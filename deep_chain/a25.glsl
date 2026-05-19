#include "a26.glsl"

float chain_a25(vec2 uv, float t) {
    return chain_a26(uv, t) + sin(t + uv.x * float(25 + 1)) * 0.01;
}
