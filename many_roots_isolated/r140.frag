#version 450
#include "priv140.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r140(0.0)); }
