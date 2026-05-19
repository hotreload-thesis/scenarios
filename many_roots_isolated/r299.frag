#version 450
#include "priv299.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r299(0.0)); }
