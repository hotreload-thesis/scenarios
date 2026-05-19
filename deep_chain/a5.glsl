#include "a6.glsl"

float chain_a5(vec2 uv, float t) {
    return chain_a6(uv, t) + sin(t + uv.x * float(5 + 1)) * 0.01;
}
