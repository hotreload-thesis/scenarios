#version 450
#include "priv363.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r363(0.0)); }
