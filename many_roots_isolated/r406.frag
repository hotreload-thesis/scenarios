#version 450
#include "priv406.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r406(0.0)); }
