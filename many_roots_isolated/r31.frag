#version 450
#include "priv31.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r31(0.0)); }
