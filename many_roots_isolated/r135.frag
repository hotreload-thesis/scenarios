#version 450
#include "priv135.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r135(0.0)); }
