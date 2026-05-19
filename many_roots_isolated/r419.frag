#version 450
#include "priv419.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r419(0.0)); }
