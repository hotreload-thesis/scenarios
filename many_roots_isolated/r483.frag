#version 450
#include "priv483.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r483(0.0)); }
