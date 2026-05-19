#version 450
#include "priv408.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r408(0.0)); }
