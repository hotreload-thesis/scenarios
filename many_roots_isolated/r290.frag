#version 450
#include "priv290.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r290(0.0)); }
