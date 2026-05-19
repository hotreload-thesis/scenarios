#version 450
#include "priv364.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r364(0.0)); }
