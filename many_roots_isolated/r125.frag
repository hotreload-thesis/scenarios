#version 450
#include "priv125.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r125(0.0)); }
