#version 450
#include "priv422.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r422(0.0)); }
