#version 450
#include "priv183.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r183(0.0)); }
