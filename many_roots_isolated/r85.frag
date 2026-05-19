#version 450
#include "priv85.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r85(0.0)); }
