#version 450
#include "priv309.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r309(0.0)); }
