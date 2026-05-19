#version 450
#include "priv13.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r13(0.0)); }
