#version 450
#include "priv212.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r212(0.0)); }
