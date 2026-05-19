#version 450
#include "priv21.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r21(0.0)); }
