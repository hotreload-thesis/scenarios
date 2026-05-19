#version 450
#include "priv340.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r340(0.0)); }
