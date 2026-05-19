#include "a27.glsl"

float chain_a26(vec2 uv, float t) {
    return chain_a27(uv, t) + sin(t + uv.x * float(26 + 1)) * 0.01;
}
