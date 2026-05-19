#version 450
#include "priv15.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r15(0.0)); }
