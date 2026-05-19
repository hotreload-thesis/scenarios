#version 450
#include "priv170.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r170(0.0)); }
