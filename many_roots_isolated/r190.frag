#version 450
#include "priv190.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r190(0.0)); }
