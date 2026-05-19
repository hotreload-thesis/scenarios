#version 450
#include "priv245.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r245(0.0)); }
