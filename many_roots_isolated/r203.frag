#version 450
#include "priv203.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r203(0.0)); }
