#version 450
#include "priv141.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r141(0.0)); }
