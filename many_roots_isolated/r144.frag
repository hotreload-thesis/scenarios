#version 450
#include "priv144.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r144(0.0)); }
