#version 450
#include "priv343.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r343(0.0)); }
