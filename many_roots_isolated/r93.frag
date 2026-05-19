#version 450
#include "priv93.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r93(0.0)); }
