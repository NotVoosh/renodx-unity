#include "../common.hlsli"

Texture2D<float4> t0 : register(t0);
SamplerState s0_s : register(s0);

cbuffer cb0 : register(b0) {
  float4 cb0[1];
}

// Shin Megami Tensei III Nocturne HD Remaster (Custom/SemiTransparent - 3D scene composite)
void main(
    float4 v0 : SV_POSITION0,
    float4 v1 : COLOR0,
    float2 v2 : TEXCOORD1,
    out float4 o0 : SV_Target0) {
  float4 r0, r1;

  r0.xyzw = t0.Sample(s0_s, v2.xy).xyzw;
  r0.xyzw = v1.xyzw * r0.xyzw;
  r0.xyz = float3(1.10000002, 1.10000002, 1.10000002) * r0.xyz;
  o0.w = 1.25 * r0.w;
  r0.w = min(1.0, cb0[0].y);

  if (RENODX_TONE_MAP_TYPE == 0.f) {
    r0.xyz = saturate(r0.xyz * r0.www);
    r1.xyz = 1.0 / (1.0 + exp2(-cb0[0].zzz * (r0.xyz - 0.5) * 1.44269502));
    r0.xyz = (cb0[0].z != 0.0) ? r1.xyz : r0.xyz;
  } else {
    r0.xyz = max(0.f, r0.xyz * r0.www);
    if (cb0[0].z != 0.0) {
      float3 sdr = saturate(r0.xyz);
      float3 hdr_excess = r0.xyz - sdr;
      r1.xyz = 1.0 / (1.0 + exp2(-cb0[0].zzz * (sdr - 0.5) * 1.44269502));
      r0.xyz = r1.xyz + hdr_excess;
    }
  }

  r0.xyz = renodx::color::srgb::DecodeSafe(r0.xyz);
  if (CUSTOM_COUNT_OLD_2 == CUSTOM_COUNT_NEW_2) {
    r0.xyz = GradeAndDisplayMap(r0.xyz);
  }
  if (CUSTOM_COUNT_OLD == CUSTOM_COUNT_NEW) {
    r0.xyz = PostToneMapScale(r0.xyz, true);
  } else {
    r0.xyz = renodx::color::srgb::EncodeSafe(r0.xyz);
  }
  o0.xyz = r0.xyz;
  return;
}
