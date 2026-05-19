#version 450
#include "priv5.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r5(0.0)); }
