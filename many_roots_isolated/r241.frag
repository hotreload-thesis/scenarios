#version 450
#include "priv241.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r241(0.0)); }
