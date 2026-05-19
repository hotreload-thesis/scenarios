#version 450
#include "priv442.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r442(0.0)); }
