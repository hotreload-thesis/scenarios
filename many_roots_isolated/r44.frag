#version 450
#include "priv44.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r44(0.0)); }
