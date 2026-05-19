#version 450
#include "priv382.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r382(0.0)); }
