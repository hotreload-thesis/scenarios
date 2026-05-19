#version 450
#include "priv206.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r206(0.0)); }
