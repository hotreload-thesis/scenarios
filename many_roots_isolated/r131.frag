#version 450
#include "priv131.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r131(0.0)); }
