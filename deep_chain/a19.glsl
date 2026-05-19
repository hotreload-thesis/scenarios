#include "a20.glsl"

float chain_a19(vec2 uv, float t) {
    return chain_a20(uv, t) + sin(t + uv.x * float(19 + 1)) * 0.01;
}
