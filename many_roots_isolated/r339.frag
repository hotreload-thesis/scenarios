#version 450
#include "priv339.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r339(0.0)); }
