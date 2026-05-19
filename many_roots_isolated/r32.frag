#version 450
#include "priv32.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r32(0.0)); }
