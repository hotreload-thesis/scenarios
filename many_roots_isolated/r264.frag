#version 450
#include "priv264.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r264(0.0)); }
