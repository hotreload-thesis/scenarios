#version 450
#include "priv420.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r420(0.0)); }
