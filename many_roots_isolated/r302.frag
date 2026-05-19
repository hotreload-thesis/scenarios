#version 450
#include "priv302.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r302(0.0)); }
