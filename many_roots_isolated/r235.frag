#version 450
#include "priv235.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r235(0.0)); }
