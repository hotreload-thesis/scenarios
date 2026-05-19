#version 450
#include "priv40.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r40(0.0)); }
