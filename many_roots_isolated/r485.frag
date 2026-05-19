#version 450
#include "priv485.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r485(0.0)); }
