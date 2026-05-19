#version 450
#include "priv88.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r88(0.0)); }
