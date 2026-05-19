#version 450
#include "priv394.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r394(0.0)); }
