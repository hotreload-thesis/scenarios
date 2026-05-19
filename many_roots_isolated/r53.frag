#version 450
#include "priv53.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r53(0.0)); }
