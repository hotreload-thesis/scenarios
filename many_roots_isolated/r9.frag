#version 450
#include "priv9.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r9(0.0)); }
