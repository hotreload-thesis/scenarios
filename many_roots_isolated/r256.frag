#version 450
#include "priv256.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r256(0.0)); }
