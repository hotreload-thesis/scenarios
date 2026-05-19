#version 450
#include "priv305.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r305(0.0)); }
