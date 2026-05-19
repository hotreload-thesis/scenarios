#version 450
#include "priv387.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r387(0.0)); }
