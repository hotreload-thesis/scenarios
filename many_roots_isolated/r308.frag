#version 450
#include "priv308.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r308(0.0)); }
