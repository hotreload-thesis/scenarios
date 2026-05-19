#version 450
#include "priv220.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r220(0.0)); }
