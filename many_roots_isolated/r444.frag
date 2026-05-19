#version 450
#include "priv444.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r444(0.0)); }
