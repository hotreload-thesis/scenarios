#version 450
#include "priv413.glsl"
layout(location = 0) out vec4 outColor;
void main() { outColor = vec4(priv_r413(0.0)); }
