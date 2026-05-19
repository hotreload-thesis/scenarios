#version 450
#include "priv130.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r130(0.0)); }
