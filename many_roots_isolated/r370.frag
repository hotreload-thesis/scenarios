#version 450
#include "priv370.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r370(0.0)); }
