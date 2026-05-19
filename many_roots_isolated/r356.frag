#version 450
#include "priv356.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r356(0.0)); }
