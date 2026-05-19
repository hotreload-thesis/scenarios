#version 450

#include "common.glsl"

layout(location = 0) in vec2 inPosition;
layout(location = 1) in vec3 inColor;

layout(location = 0) out vec2 fragUV;
layout(location = 1) out vec3 fragColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    gl_Position = vec4(inPosition * diamond_common(0.5), 0.0, 1.0);
    fragUV = inPosition * 0.5 + 0.5;
    fragColor = inColor;
}