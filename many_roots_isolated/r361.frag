#version 450
#include "priv361.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r361(0.0)); }
