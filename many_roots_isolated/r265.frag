#version 450
#include "priv265.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r265(0.0)); }
