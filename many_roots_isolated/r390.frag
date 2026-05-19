#version 450
#include "priv390.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r390(0.0)); }
