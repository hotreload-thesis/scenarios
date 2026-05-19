#version 450
#include "priv365.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r365(0.0)); }
