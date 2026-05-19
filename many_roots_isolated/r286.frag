#version 450
#include "priv286.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r286(0.0)); }
