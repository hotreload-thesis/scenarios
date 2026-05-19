#version 450
#include "priv104.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r104(0.0)); }
