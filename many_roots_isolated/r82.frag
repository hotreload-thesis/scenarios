#version 450
#include "priv82.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r82(0.0)); }
