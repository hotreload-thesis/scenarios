#version 450
#include "priv61.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r61(0.0)); }
