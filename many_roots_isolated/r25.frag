#version 450
#include "priv25.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r25(0.0)); }
