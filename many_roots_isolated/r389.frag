#version 450
#include "priv389.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r389(0.0)); }
