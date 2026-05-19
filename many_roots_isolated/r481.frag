#version 450
#include "priv481.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r481(0.0)); }
