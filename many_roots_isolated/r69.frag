#version 450
#include "priv69.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r69(0.0)); }
