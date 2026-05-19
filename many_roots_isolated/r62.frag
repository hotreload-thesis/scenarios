#version 450
#include "priv62.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r62(0.0)); }
