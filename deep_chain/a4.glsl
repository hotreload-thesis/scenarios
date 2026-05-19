#include "a5.glsl"

float chain_a4(vec2 uv, float t) {
    return chain_a5(uv, t) + sin(t + uv.x * float(4 + 1)) * 0.01;
}
