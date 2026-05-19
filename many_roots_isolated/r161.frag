#version 450
#include "priv161.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r161(0.0)); }
