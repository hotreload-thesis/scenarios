#version 450
#include "priv87.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r87(0.0)); }
