#version 450
#include "priv333.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r333(0.0)); }
