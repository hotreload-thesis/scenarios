#version 450
#include "priv14.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r14(0.0)); }
