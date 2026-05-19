#version 450
#include "priv385.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r385(0.0)); }
