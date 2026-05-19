#version 450
#include "priv425.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r425(0.0)); }
