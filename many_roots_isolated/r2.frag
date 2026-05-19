#version 450
#include "priv2.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r2(0.0)); }
