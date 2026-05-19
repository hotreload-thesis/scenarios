#version 450
#include "priv12.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r12(0.0)); }
