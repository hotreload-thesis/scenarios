#version 450
#include "priv275.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r275(0.0)); }
