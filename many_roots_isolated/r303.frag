#version 450
#include "priv303.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r303(0.0)); }
