#version 450
#include "priv475.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r475(0.0)); }
