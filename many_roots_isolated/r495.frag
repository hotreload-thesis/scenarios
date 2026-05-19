#version 450
#include "priv495.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r495(0.0)); }
