#version 450
#include "priv448.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r448(0.0)); }
