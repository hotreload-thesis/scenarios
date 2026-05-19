#version 450
#include "priv182.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r182(0.0)); }
