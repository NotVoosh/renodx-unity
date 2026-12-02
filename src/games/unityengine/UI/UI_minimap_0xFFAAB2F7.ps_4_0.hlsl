#include "../common.hlsli"

Texture2D<float4> t0 : register(t0);
Texture2D<float4> t1 : register(t1);
Texture2D<float4> t2 : register(t2);
Texture2D<float4> t3 : register(t3);
Texture2D<float4> t4 : register(t4);
Texture2D<float4> t5 : register(t5);
Texture2D<float4> t6 : register(t6);
Texture2D<float4> t7 : register(t7);

SamplerState s0_s : register(s0);
SamplerState s1_s : register(s1);
SamplerState s2_s : register(s2);
SamplerState s3_s : register(s3);
SamplerState s4_s : register(s4);
SamplerState s5_s : register(s5);
SamplerState s6_s : register(s6);
SamplerState s7_s : register(s7);

cbuffer cb1 : register(b1){
  float4 cb1[11];
}

cbuffer cb0 : register(b0){
  float4 cb0[13];
}

#define cmp -

void main(
  float4 v0 : SV_POSITION0,
  float4 v1 : INTERP0,
  float4 v2 : INTERP1,
  float4 v3 : INTERP2,
  float4 v4 : INTERP3,
  float3 v5 : INTERP4,
  float3 v6 : INTERP5,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = -cb1[9].xyz + float3(1, 1, 1);
  r1.xyzw = t1.Sample(s1_s, v1.xy).xyzw;
  r2.xyz = -r1.xyz + float3(1, 1, 1);
  r2.xyz = r2.xyz + r2.xyz;
  r0.xyz = -r2.xyz * r0.xyz + float3(1, 1, 1);
  r2.xyz = cmp(float3(0.5, 0.5, 0.5) >= cb1[9].xyz);
  r3.xyz = r2.xyz ? float3(0, 0, 0) : float3(1, 1, 1);
  r2.xyz = r2.xyz ? float3(1, 1, 1) : 0;
  r0.xyz = r0.xyz * r3.xyz;
  r1.xyz = r1.xyz * cb1[9].xyz;
  r1.xyz = r1.xyz + r1.xyz;
  r0.xyz = r1.xyz * r2.xyz + r0.xyz;
  r0.w = -cb1[10].x + 1;
  r1.xyz = r0.www * r0.xyz + cb1[10].xxx;
  r0.xyz = r0.xyz + -r1.xyz;
  r0.w = r1.w + -cb1[1].y;
  r1.w = r1.w + -cb1[8].x;
  r2.x = -cb1[1].y + cb1[1].x;
  r2.x = 1 / r2.x;
  r0.w = saturate(r0.w * r2.x);
  r2.x = r0.w * -2 + 3;
  r0.w = r0.w * r0.w;
  r0.w = r0.w * r2.x;
  r0.xyz = r0.www * r0.xyz + r1.xyz;
  r1.xyz = -r0.xyz + cb1[7].xyz;
  r2.x = r0.w * cb1[7].w;
  r0.xyz = r2.xxx * r1.xyz + r0.xyz;
  r1.xyz = -r0.xyz + cb1[0].xyz;
  r2.x = -cb1[8].x + cb1[8].y;
  r2.x = 1 / r2.x;
  r1.w = saturate(r1.w * r2.x);
  r2.x = r1.w * -2 + 3;
  r1.w = r1.w * r1.w;
  r1.w = r1.w * r2.x;
  r0.w = r0.w * r1.w;
  r0.w = r0.w * cb1[0].w;
  r0.xyz = r0.www * r1.xyz + r0.xyz;
  r1.xyz = cmp(float3(0.5, 0.5, 0.5) >= r0.xyz);
  r2.xyz = r1.xyz ? float3(1, 1, 1) : 0;
  r1.xyz = r1.xyz ? float3(0, 0, 0) : float3(1, 1, 1);
  r3.xyz = -r0.xyz + float3(1, 1, 1);
  r3.xyz = r3.xyz + r3.xyz;
  r4.xy = v1.xy * cb0[8].xy + cb0[8].zw;
  r4.zw = r4.xy * cb0[10].xy + cb0[10].zw;
  r5.xyzw = t5.Sample(s5_s, r4.zw).xyzw;
  r5.yw = float2(0, 0);
  r6.xyzw = t6.SampleLevel(s6_s, r5.xy, 0).xyzw;
  r7.xyz = -r6.xyz + cb1[4].xyz;
  r6.xyz = cb1[4].www * r7.xyz + r6.xyz;
  r7.xyz = -r6.xyz + float3(1, 1, 1);
  r6.xyz = r0.xyz * r6.xyz;
  r6.xyz = r6.xyz + r6.xyz;
  r3.xyz = -r3.xyz * r7.xyz + float3(1, 1, 1);
  r1.xyz = r1.xyz * r3.xyz;
  r1.xyz = r6.xyz * r2.xyz + r1.xyz;
  r1.xyz = -r0.xyz + r1.xyz;
  r2.xy = r4.xy * cb0[5].xy + cb0[5].zw;
  r2.xyzw = t2.Sample(s2_s, r2.xy).xyzw;
  r0.w = saturate(r2.x + r2.x);
  r1.w = r0.w * -2 + 3;
  r0.w = r0.w * r0.w;
  r0.w = r0.w * r1.w;
  r2.xy = r4.xy * cb0[3].xy + cb0[3].zw;
  r2.xyzw = t0.Sample(s0_s, r2.xy).xyzw;
  r1.w = -r2.x + 1;
  r0.w = r0.w * r1.w;
  r1.w = r1.w * cb1[6].x;
  r0.xyz = r0.www * r1.xyz + r0.xyz;
  r1.x = dot(r0.xyz, float3(0.2126729, 0.7151522, 0.072175));
  r2.yzw = r0.xyz + -r1.xxx;
  r1.xyz = r0.www * r2.yzw + r1.xxx;
  r1.xyz = r1.xyz * cb1[3].xyz + -r0.xyz;
  r0.xyz = r2.xxx * r1.xyz + r0.xyz;
  r1.xy = r4.xy * cb0[12].xy + cb0[12].zw;
  r2.xy = r4.xy * cb0[7].xy + cb0[7].zw;
  r2.xyzw = t3.Sample(s3_s, r2.xy).xyzw;
  r3.xyzw = t7.Sample(s7_s, r1.xy).xyzw;
  r5.z = r3.x;
  r3.xyzw = t6.Sample(s6_s, r5.zw).xyzw;
  r1.xyz = -r0.xyz + r3.xyz;
  r0.w = r1.w * r3.w;
  r0.xyz = r0.www * r1.xyz + r0.xyz;
  r2.y = 0.5;
  r1.xyzw = t4.Sample(s4_s, r2.xy).xyzw;
  r1.xyz = -r0.xyz + r1.xyz;
  r0.xyz = r1.www * r1.xyz + r0.xyz;
  r0.xyz = r0.xyz * v4.xyz;
  r1.x = v4.w * 255;
  r1.w = round(r1.x);
  r0.w = 0.003921569;
  r1.xyz = v4.xyz;
  r0.xyzw = r0.xyzw * r1.xyzw;
  o0.xyz = r0.www * r0.xyz;
  o0.w = r0.w;
  if(CUSTOM_ROLLOFF_UI == 1.f){
    o0.xyz = CUSTOM_GAMMA_SPACE != 0.f ? renodx::color::srgb::DecodeSafe(o0.xyz) : o0.xyz;
    o0.xyz = rolloff(o0.xyz, 0.85f, true);
    o0.xyz = CUSTOM_GAMMA_SPACE != 0.f ? renodx::color::srgb::EncodeSafe(o0.xyz) : o0.xyz;
  } else if(CUSTOM_ROLLOFF_UI == 2.f){
    o0.xyz = saturate(o0.xyz);
  }
  o0.w = saturate(o0.w);
  return;
}
