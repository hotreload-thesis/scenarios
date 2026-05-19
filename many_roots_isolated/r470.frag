#version 450
#include "priv470.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r470(0.0)); }
