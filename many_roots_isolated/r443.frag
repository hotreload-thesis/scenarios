#version 450
#include "priv443.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r443(0.0)); }
