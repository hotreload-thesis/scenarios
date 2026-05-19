#include "a10.glsl"

float chain_a9(vec2 uv, float t) {
    return chain_a10(uv, t) + sin(t + uv.x * float(9 + 1)) * 0.01;
}
