#version 450
#include "priv415.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r415(0.0)); }
