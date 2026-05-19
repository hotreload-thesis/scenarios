#version 450
#include "priv342.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r342(0.0)); }
