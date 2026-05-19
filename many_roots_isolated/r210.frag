#version 450
#include "priv210.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r210(0.0)); }
