#version 450
#include "priv48.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r48(0.0)); }
