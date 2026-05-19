#version 450
#include "priv222.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r222(0.0)); }
