#version 450
#include "priv215.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r215(0.0)); }
