#version 450
#include "priv129.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r129(0.0)); }
