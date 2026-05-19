#version 450
#include "priv386.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r386(0.0)); }
