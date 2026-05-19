#version 450
#include "priv251.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r251(0.0)); }
