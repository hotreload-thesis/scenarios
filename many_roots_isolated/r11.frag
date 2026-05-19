#version 450
#include "priv11.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r11(0.0)); }
