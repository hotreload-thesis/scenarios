#version 450
#include "priv42.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r42(0.0)); }
