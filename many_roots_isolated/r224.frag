#version 450
#include "priv224.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r224(0.0)); }
