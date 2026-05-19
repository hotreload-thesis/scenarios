#version 450
#include "priv95.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r95(0.0)); }
