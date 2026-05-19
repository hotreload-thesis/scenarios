#version 450
#include "priv400.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r400(0.0)); }
