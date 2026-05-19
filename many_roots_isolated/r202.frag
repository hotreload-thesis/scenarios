#version 450
#include "priv202.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r202(0.0)); }
