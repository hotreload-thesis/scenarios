#version 450
#include "a0.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    float v = chain_a0(fragUV, pc.time);
    outColor = vec4(vec3(v), 1.0);
}
