#version 450
#include "priv298.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r298(0.0)); }
