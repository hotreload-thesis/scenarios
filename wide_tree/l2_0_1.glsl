// wide_tree level-2 node 0_1
#include "l3_0_1_0.glsl"
#include "l3_0_1_1.glsl"
#include "l3_0_1_2.glsl"

float wide_l2_0_1(vec2 uv, float t) {
    return wide_l3_0_1_0(uv, t)
         + wide_l3_0_1_1(uv, t)
         + wide_l3_0_1_2(uv, t);
}
