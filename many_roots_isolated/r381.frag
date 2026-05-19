#version 450
#include "priv381.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r381(0.0)); }
