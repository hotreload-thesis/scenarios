#version 450
#include "priv127.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r127(0.0)); }
