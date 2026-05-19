#version 450
#include "priv20.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r20(0.0)); }
