#version 450
#include "priv204.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r204(0.0)); }
