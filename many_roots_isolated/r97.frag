#version 450
#include "priv97.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r97(0.0)); }
