#version 450
#include "priv234.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r234(0.0)); }
