#version 450
#include "priv45.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r45(0.0)); }
