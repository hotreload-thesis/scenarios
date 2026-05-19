#version 450
#include "priv384.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r384(0.0)); }
