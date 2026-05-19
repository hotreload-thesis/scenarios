#version 450
#include "priv121.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r121(0.0)); }
