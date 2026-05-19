#version 450
#include "priv41.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r41(0.0)); }
