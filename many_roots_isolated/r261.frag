#version 450
#include "priv261.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r261(0.0)); }
