#include "../shared.h"

Texture2D<float4> t0 : register(t0);
SamplerState s0_s : register(s0);

cbuffer cb0 : register(b0) {
  float4 cb0[4];
}

// Shin Megami Tensei III Nocturne HD Remaster (Atlus/AtlusMat_Adjust)
void main(
    float2 v0 : TEXCOORD0,
    float4 v1 : SV_POSITION0,
    out float4 o0 : SV_Target0) {
  float4 r0, r1;

  r0.xyzw = t0.Sample(s0_s, v0.xy).xyzw;
  r0.xyz = cb0[2].xyz * r0.xyz;
  o0.w = r0.w;

  if (RENODX_TONE_MAP_TYPE == 0.f) {
    r0.xyz = saturate(cb0[3].xxx * r0.xyz);
    r1.xyz = 1.0 / (1.0 + exp2(-cb0[3].yyy * (r0.xyz - 0.5) * 1.44269502));
    o0.xyz = (cb0[3].y != 0.0) ? r1.xyz : r0.xyz;
  } else {
    r0.xyz = max(0.f, cb0[3].xxx * r0.xyz);
    if (cb0[3].y != 0.0) {
      float3 sdr = saturate(r0.xyz);
      float3 hdr_excess = r0.xyz - sdr;
      r1.xyz = 1.0 / (1.0 + exp2(-cb0[3].yyy * (sdr - 0.5) * 1.44269502));
      o0.xyz = r1.xyz + hdr_excess;
    } else {
      o0.xyz = r0.xyz;
    }
  }
  return;
}
