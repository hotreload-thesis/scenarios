#version 450
#include "priv175.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r175(0.0)); }
