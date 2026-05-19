#version 450
#include "priv383.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r383(0.0)); }
