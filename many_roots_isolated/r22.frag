#version 450
#include "priv22.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r22(0.0)); }
