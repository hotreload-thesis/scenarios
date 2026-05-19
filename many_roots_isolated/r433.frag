#version 450
#include "priv433.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r433(0.0)); }
