#version 450
#include "priv281.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r281(0.0)); }
