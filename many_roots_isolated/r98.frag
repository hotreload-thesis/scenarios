#version 450
#include "priv98.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r98(0.0)); }
