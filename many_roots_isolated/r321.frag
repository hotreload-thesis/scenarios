#version 450
#include "priv321.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r321(0.0)); }
