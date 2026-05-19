#version 450
#include "priv410.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r410(0.0)); }
