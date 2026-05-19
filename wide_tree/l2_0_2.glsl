// wide_tree level-2 node 0_2
#include "l3_0_2_0.glsl"
#include "l3_0_2_1.glsl"
#include "l3_0_2_2.glsl"

float wide_l2_0_2(vec2 uv, float t) {
    return wide_l3_0_2_0(uv, t)
         + wide_l3_0_2_1(uv, t)
         + wide_l3_0_2_2(uv, t);
}
