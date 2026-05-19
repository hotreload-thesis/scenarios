#include "a11.glsl"

float chain_a10(vec2 uv, float t) {
    return chain_a11(uv, t) + sin(t + uv.x * float(10 + 1)) * 0.01;
}
