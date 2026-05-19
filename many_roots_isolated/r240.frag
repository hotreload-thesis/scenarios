#version 450
#include "priv240.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r240(0.0)); }
