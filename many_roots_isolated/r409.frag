#version 450
#include "priv409.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r409(0.0)); }
