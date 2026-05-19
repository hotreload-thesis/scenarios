#version 450
#include "priv431.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r431(0.0)); }
