#version 450
#include "priv322.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r322(0.0)); }
