#version 450
#include "priv150.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r150(0.0)); }
