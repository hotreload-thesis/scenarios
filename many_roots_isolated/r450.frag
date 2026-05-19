#version 450
#include "priv450.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r450(0.0)); }
