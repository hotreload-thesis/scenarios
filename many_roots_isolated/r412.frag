#version 450
#include "priv412.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r412(0.0)); }
