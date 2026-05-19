#version 450
#include "priv440.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r440(0.0)); }
