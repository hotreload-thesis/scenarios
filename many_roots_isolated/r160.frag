#version 450
#include "priv160.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r160(0.0)); }
