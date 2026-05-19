#version 450
#include "priv445.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r445(0.0)); }
