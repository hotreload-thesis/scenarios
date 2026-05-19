#version 450
#include "priv402.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r402(0.0)); }
