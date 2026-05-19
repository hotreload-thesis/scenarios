#version 450
#include "priv269.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r269(0.0)); }
