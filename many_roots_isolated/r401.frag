#version 450
#include "priv401.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r401(0.0)); }
