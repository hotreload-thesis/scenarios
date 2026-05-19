#version 450
#include "priv319.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r319(0.0)); }
