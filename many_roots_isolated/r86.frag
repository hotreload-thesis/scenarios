#version 450
#include "priv86.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r86(0.0)); }
