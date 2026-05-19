#version 450
#include "priv163.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r163(0.0)); }
