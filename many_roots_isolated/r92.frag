#version 450
#include "priv92.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r92(0.0)); }
