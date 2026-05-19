#version 450
#include "priv465.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r465(0.0)); }
