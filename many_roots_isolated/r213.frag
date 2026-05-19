#version 450
#include "priv213.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r213(0.0)); }
