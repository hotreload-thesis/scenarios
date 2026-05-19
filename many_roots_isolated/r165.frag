#version 450
#include "priv165.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r165(0.0)); }
