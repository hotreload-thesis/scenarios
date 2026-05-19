#include "a19.glsl"

float chain_a18(vec2 uv, float t) {
    return chain_a19(uv, t) + sin(t + uv.x * float(18 + 1)) * 0.01;
}
