#version 450
#include "priv360.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r360(0.0)); }
