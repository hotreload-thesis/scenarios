#version 450
#include "priv110.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r110(0.0)); }
