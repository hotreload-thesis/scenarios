#version 450
#include "priv279.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r279(0.0)); }
