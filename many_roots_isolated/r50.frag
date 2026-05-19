#version 450
#include "priv50.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r50(0.0)); }
