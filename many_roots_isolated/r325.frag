#version 450
#include "priv325.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r325(0.0)); }
