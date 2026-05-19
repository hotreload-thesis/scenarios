#version 450
#include "priv38.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r38(0.0)); }
