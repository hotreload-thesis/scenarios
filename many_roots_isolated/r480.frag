#version 450
#include "priv480.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r480(0.0)); }
