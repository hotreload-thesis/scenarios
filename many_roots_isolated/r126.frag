#version 450
#include "priv126.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r126(0.0)); }
