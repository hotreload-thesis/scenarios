#version 450
#include "priv120.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r120(0.0)); }
