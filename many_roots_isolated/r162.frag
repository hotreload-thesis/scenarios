#version 450
#include "priv162.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r162(0.0)); }
