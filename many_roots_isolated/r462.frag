#version 450
#include "priv462.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r462(0.0)); }
