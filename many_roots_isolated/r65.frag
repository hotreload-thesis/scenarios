#version 450
#include "priv65.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r65(0.0)); }
