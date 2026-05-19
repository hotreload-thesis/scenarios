#version 450
#include "priv312.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r312(0.0)); }
