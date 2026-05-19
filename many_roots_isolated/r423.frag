#version 450
#include "priv423.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r423(0.0)); }
