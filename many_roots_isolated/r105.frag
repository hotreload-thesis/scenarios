#version 450
#include "priv105.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r105(0.0)); }
