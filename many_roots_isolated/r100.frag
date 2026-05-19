#version 450
#include "priv100.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r100(0.0)); }
