#version 450
#include "priv103.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r103(0.0)); }
