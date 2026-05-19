#version 450
#include "priv460.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r460(0.0)); }
