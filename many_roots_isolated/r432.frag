#version 450
#include "priv432.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r432(0.0)); }
