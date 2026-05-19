#version 450
#include "priv89.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r89(0.0)); }
