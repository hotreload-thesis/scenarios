#version 450
#include "priv355.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r355(0.0)); }
