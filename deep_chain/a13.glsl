#include "a14.glsl"

float chain_a13(vec2 uv, float t) {
    return chain_a14(uv, t) + sin(t + uv.x * float(13 + 1)) * 0.01;
}
