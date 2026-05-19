#version 450
#include "priv94.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r94(0.0)); }
