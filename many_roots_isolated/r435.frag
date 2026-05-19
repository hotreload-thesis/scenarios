#version 450
#include "priv435.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r435(0.0)); }
