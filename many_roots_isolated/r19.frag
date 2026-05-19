#version 450
#include "priv19.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r19(0.0)); }
