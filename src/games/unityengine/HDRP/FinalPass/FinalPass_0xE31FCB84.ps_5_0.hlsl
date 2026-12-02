#include "../../common.hlsli"

Texture2DArray<float4> t0 : register(t0);
cbuffer cb0 : register(b0) {
  float4 cb0[5];
}

void main(
    float4 v0: SV_POSITION0,
    float2 v1: TEXCOORD0,
    out float4 o0: SV_Target0) {
  float4 r0;
  uint4 r1;

  r0.xy = v1.xy * cb0[3].xy + cb0[3].zw;
  r0.xy = r0.xy * cb0[4].xy;
  r1.xy = (uint2)r0.xy;
  r1.zw = uint2(0, 0);
  o0.xyzw = t0.Load(r1.xyzw).xyzw;
  if (CUSTOM_COUNT_OLD == CUSTOM_COUNT_NEW) {
    o0.xyz = PostToneMapScale(o0.xyz);
  }
  return;
}
