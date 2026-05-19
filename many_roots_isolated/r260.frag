#version 450
#include "priv260.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r260(0.0)); }
