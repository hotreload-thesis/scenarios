#version 450
#include "priv164.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r164(0.0)); }
