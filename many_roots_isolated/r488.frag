#version 450
#include "priv488.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r488(0.0)); }
