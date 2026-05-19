#version 450
#include "priv221.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r221(0.0)); }
