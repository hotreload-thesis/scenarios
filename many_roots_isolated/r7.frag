#version 450
#include "priv7.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r7(0.0)); }
