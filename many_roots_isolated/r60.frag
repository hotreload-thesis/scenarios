#version 450
#include "priv60.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r60(0.0)); }
