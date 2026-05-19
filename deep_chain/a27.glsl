#include "a28.glsl"

float chain_a27(vec2 uv, float t) {
    return chain_a28(uv, t) + sin(t + uv.x * float(27 + 1)) * 0.01;
}
