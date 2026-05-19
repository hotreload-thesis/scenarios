#version 450
#include "priv311.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r311(0.0)); }
