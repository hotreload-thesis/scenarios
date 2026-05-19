// wide_tree level-2 node 2_0
#include "l3_2_0_0.glsl"
#include "l3_2_0_1.glsl"
#include "l3_2_0_2.glsl"

float wide_l2_2_0(vec2 uv, float t) {
    return wide_l3_2_0_0(uv, t)
         + wide_l3_2_0_1(uv, t)
         + wide_l3_2_0_2(uv, t);
}
