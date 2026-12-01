#include "../common.hlsli"

Texture2D<float4> t0 : register(t0);

SamplerState s0_s : register(s0);

cbuffer cb0 : register(b0){
  float4 cb0[5];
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
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v4.w * 255;
  r0.x = round(r0.x);
  r0.w = r0.x * 0.003921569;
  r1.xy = v1.xy * cb0[1].xy + cb0[1].zw;
  r1.xyzw = t0.Sample(s0_s, r1.xy).xyzw;
  r2.x = dot(r1.xyz, float3(0.2126729, 0.7151522, 0.072175));
  r1.xyz = r1.xyz + -r2.xxx;
  r1.xyz = cb0[2].xxx * r1.xyz + r2.xxx;
  r3.xyzw = r1.xyzw * v4.xyzw;
  r0.xyz = v4.xyz;
  r0.xyzw = r0.xyzw * r3.xyzw;
  r1.xy = -cb0[4].xy + cb0[4].zw;
  r1.xy = r1.xy + -abs(v2.xy);
  r1.xy = saturate(r1.xy * v2.zw);
  r1.x = r1.y * r1.x;
  r0.w = r0.w * r1.x;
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
