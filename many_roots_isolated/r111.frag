#version 450
#include "priv111.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r111(0.0)); }
