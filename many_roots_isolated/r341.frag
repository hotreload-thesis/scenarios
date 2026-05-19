#version 450
#include "priv341.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r341(0.0)); }
