#version 450
#include "priv284.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r284(0.0)); }
