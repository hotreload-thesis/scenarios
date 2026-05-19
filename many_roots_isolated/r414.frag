#version 450
#include "priv414.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r414(0.0)); }
