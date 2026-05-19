#version 450
#include "priv231.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r231(0.0)); }
