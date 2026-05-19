#version 450
#include "priv145.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r145(0.0)); }
