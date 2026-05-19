#version 450
#include "priv403.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r403(0.0)); }
