#version 450
#include "priv250.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r250(0.0)); }
