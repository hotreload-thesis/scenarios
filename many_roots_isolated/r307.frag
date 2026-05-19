#version 450
#include "priv307.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r307(0.0)); }
