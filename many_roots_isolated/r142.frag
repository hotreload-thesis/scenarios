#version 450
#include "priv142.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r142(0.0)); }
