#version 450
#include "priv301.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r301(0.0)); }
