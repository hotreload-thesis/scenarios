#version 450
#include "priv352.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r352(0.0)); }
