#version 450
#include "priv200.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r200(0.0)); }
