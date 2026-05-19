#version 450
#include "priv122.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r122(0.0)); }
