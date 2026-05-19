#version 450
#include "priv18.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r18(0.0)); }
