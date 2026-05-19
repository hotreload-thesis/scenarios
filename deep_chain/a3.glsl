#include "a4.glsl"

float chain_a3(vec2 uv, float t) {
    return chain_a4(uv, t) + sin(t + uv.x * float(3 + 1)) * 0.01;
}
