#version 450
#include "priv192.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r192(0.0)); }
