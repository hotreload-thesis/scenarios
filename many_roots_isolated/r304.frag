#version 450
#include "priv304.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r304(0.0)); }
