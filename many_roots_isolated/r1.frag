#version 450
#include "priv1.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r1(0.0)); }
