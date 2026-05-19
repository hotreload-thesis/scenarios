#version 450
#include "priv441.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r441(0.0)); }
