#version 450
#include "priv380.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r380(0.0)); }
