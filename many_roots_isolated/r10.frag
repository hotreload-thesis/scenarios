#version 450
#include "priv10.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r10(0.0)); }
