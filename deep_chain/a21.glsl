#include "a22.glsl"

float chain_a21(vec2 uv, float t) {
    return chain_a22(uv, t) + sin(t + uv.x * float(21 + 1)) * 0.01;
}
