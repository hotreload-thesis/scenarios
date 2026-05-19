#version 450
#include "priv330.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r330(0.0)); }
