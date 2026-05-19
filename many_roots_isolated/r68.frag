#version 450
#include "priv68.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r68(0.0)); }
