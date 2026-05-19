#version 450
#include "priv315.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r315(0.0)); }
