#version 450
#include "priv91.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r91(0.0)); }
