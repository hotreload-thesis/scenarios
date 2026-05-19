#version 450
#include "priv26.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r26(0.0)); }
