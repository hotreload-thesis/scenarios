#version 450
#include "priv80.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r80(0.0)); }
