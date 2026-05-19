#version 450
#include "priv84.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r84(0.0)); }
