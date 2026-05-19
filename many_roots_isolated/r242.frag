#version 450
#include "priv242.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r242(0.0)); }
