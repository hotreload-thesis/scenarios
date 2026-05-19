#include "a18.glsl"

float chain_a17(vec2 uv, float t) {
    return chain_a18(uv, t) + sin(t + uv.x * float(17 + 1)) * 0.01;
}
