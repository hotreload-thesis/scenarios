#version 450
#include "priv73.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r73(0.0)); }
