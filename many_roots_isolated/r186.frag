#version 450
#include "priv186.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r186(0.0)); }
