#version 450
#include "priv232.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r232(0.0)); }
