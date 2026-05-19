#version 450
#include "priv112.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r112(0.0)); }
