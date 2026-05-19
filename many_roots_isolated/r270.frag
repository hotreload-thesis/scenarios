#version 450
#include "priv270.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r270(0.0)); }
