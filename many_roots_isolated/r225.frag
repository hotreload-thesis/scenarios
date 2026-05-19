#version 450
#include "priv225.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r225(0.0)); }
