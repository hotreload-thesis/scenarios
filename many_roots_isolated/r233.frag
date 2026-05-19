#version 450
#include "priv233.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r233(0.0)); }
