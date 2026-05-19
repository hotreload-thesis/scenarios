#include "a21.glsl"

float chain_a20(vec2 uv, float t) {
    return chain_a21(uv, t) + sin(t + uv.x * float(20 + 1)) * 0.01;
}
