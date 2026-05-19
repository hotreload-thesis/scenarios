#version 450
#include "priv379.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r379(0.0)); }
