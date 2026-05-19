#version 450
#include "priv139.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r139(0.0)); }
