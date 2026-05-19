#version 450
#include "priv211.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r211(0.0)); }
