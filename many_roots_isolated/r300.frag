#version 450
#include "priv300.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r300(0.0)); }
