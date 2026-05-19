#version 450
#include "priv310.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r310(0.0)); }
