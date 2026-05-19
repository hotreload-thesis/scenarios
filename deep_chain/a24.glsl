#include "a25.glsl"

float chain_a24(vec2 uv, float t) {
    return chain_a25(uv, t) + sin(t + uv.x * float(24 + 1)) * 0.01;
}
