#version 450
#include "priv263.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r263(0.0)); }
