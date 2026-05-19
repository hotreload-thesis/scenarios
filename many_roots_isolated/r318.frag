#version 450
#include "priv318.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r318(0.0)); }
