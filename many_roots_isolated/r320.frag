#version 450
#include "priv320.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r320(0.0)); }
