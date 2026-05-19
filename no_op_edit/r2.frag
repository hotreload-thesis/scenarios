#version 450

#include "shared.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    float v = noop_shared_wave(fragUV, pc.time + 2.0);
    outColor = vec4(noop_shared_tint(v) * 1.20, 1.0);
}
