#version 450
#include "priv486.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r486(0.0)); }
