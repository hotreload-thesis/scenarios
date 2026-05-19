#version 450
#include "priv169.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r169(0.0)); }
