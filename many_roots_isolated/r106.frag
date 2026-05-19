#version 450
#include "priv106.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r106(0.0)); }
