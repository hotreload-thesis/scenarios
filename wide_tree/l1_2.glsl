// wide_tree level-1 node 2
#include "l2_2_0.glsl"
#include "l2_2_1.glsl"
#include "l2_2_2.glsl"

float wide_l1_2(vec2 uv, float t) {
    return wide_l2_2_0(uv, t)
         + wide_l2_2_1(uv, t)
         + wide_l2_2_2(uv, t);
}
