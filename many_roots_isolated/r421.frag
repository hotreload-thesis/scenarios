#version 450
#include "priv421.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r421(0.0)); }
