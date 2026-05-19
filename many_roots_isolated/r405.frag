#version 450
#include "priv405.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r405(0.0)); }
