#version 450
#include "priv3.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r3(0.0)); }
