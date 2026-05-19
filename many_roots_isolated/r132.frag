#version 450
#include "priv132.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r132(0.0)); }
