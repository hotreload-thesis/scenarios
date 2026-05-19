#version 450
#include "priv75.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r75(0.0)); }
