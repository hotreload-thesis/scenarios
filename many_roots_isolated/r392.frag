#version 450
#include "priv392.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r392(0.0)); }
