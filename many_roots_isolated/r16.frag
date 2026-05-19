#version 450
#include "priv16.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r16(0.0)); }
