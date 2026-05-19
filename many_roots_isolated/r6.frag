#version 450
#include "priv6.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r6(0.0)); }
