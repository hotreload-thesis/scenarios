#version 450
#include "priv368.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r368(0.0)); }
