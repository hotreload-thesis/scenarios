#version 450
#include "priv230.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r230(0.0)); }
