#version 450
#include "priv255.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r255(0.0)); }
