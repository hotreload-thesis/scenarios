#version 450
#include "priv23.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r23(0.0)); }
