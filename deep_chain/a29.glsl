#include "a30.glsl"

float chain_a29(vec2 uv, float t) {
    return chain_a30(uv, t) + sin(t + uv.x * float(29 + 1)) * 0.01;
}
