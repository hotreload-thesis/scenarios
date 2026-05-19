#version 450
#include "priv314.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r314(0.0)); }
