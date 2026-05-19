#version 450
#include "priv30.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r30(0.0)); }
