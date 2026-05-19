#version 450
#include "priv323.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r323(0.0)); }
