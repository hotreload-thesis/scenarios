#version 450
#include "priv205.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r205(0.0)); }
