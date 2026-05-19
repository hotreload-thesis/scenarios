#version 450
#include "priv33.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r33(0.0)); }
