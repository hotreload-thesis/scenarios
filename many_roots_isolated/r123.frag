#version 450
#include "priv123.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r123(0.0)); }
