#version 450
layout(location = 0) in vec2 fragUV;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    outColor = vec4(fragUV, 0.5 + 0.5 * sin(pc.time), 1.0);
}
