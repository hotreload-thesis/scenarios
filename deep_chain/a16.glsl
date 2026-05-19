#include "a17.glsl"

float chain_a16(vec2 uv, float t) {
    return chain_a17(uv, t) + sin(t + uv.x * float(16 + 1)) * 0.01;
}
