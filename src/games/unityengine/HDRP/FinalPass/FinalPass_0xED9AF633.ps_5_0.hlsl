#include "../../common.hlsli"

Texture2DArray<float4> t1 : register(t1);
Texture2DArray<float4> t0 : register(t0);
cbuffer cb1 : register(b1) {
  float4 cb1[51];
}
cbuffer cb0 : register(b0) {
  float4 cb0[6];
}

void main(
    float4 v0: SV_POSITION0,
    float2 v1: TEXCOORD0,
    out float4 o0: SV_Target0) {
  float4 r0;
  uint4 r1;

  r0.xy = v1.xy * cb1[50].xy;
  r0.xy = (uint2)r0.xy;
  r0.zw = cb1[50].xy + float2(-1, -1);
  r0.zw = r0.zw * cb0[3].zw;
  r0.xy = r0.xy * cb0[3].xy + r0.zw;
  r1.xy = (uint2)r0.xy;
  r1.zw = uint2(0, 0);
  r0.x = t1.Load(r1.xyzw).x;
  o0.w = (cb0[5].x == 1.0) ? r0.x : 1.0;
  r0.xy = v1.xy * cb0[3].xy + cb0[3].zw;
  r0.xy = r0.xy * cb0[4].xy;
  r1.xy = (uint2)r0.xy;
  r1.zw = uint2(0, 0);
  o0.xyz = t0.Load(r1.xyzw).xyz;
  if (CUSTOM_COUNT_OLD == CUSTOM_COUNT_NEW) {
    o0.xyz = PostToneMapScale(o0.xyz);
  }
  return;
}
