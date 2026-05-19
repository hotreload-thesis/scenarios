#version 450
#include "priv326.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r326(0.0)); }
