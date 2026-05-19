#version 450
#include "priv63.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r63(0.0)); }
