#version 450
#include "priv70.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r70(0.0)); }
