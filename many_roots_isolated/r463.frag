#version 450
#include "priv463.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r463(0.0)); }
