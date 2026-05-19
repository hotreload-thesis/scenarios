#version 450
#include "priv350.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r350(0.0)); }
