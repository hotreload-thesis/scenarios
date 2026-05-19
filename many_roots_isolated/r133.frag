#version 450
#include "priv133.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r133(0.0)); }
