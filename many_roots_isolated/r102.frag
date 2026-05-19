#version 450
#include "priv102.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r102(0.0)); }
