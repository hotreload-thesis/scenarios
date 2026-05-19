#version 450
#include "priv72.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r72(0.0)); }
