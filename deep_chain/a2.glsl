#include "a3.glsl"

float chain_a2(vec2 uv, float t) {
    return chain_a3(uv, t) + sin(t + uv.x * float(2 + 1)) * 0.01;
}
