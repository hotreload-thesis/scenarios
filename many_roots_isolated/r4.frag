#version 450
#include "priv4.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r4(0.0)); }
