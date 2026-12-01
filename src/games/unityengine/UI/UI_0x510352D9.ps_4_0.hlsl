#include "../common.hlsli"

Texture2D<float4> t0 : register(t0);

SamplerState s0_s : register(s0);

cbuffer cb0 : register(b0){
  float4 cb0[5];
}

#define cmp -

void main(
  float4 v0 : SV_POSITION0,
  float4 v1 : COLOR0,
  float2 v2 : TEXCOORD0,
  float4 v3 : TEXCOORD1,
  float4 v4 : TEXCOORD2,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = -cb0[4].xy + cb0[4].zw;
  r0.xy = r0.xy + -abs(v4.xy);
  r0.xy = saturate(r0.xy * v4.zw);
  r0.x = r0.y * r0.x;
  r0.y = v1.w * 255;
  r0.y = round(r0.y);
  r1.w = r0.y * 0.003921569;
  r2.xyzw = t0.Sample(s0_s, v2.xy).xyzw;
  r2.xyzw = r2.xyzw + cb0[3].xyzw;
  r1.xyz = v1.xyz;
  r1.xyzw = r1.xyzw * r2.xyzw;
  r0.x = r0.x * r1.w;
  o0.xyz = r0.xxx * r1.xyz;
  o0.w = r0.x;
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
