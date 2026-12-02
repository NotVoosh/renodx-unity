#include "../common.hlsli"

Texture2D<float4> t0 : register(t0);
Texture2D<float4> t1 : register(t1);
Texture2D<float4> t2 : register(t2);
Texture2D<float4> t3 : register(t3);
TextureCube<float4> t4 : register(t4);

SamplerState s0_s : register(s0);
SamplerState s1_s : register(s1);
SamplerState s2_s : register(s2);
SamplerState s3_s : register(s3);
SamplerState s4_s : register(s4);

cbuffer cb1 : register(b1){
  float4 cb1[1];
}

cbuffer cb0 : register(b0){
  float4 cb0[29];
}

#define cmp -

void main(
  float4 v0 : SV_POSITION0,
  float4 v1 : COLOR0,
  float2 v2 : TEXCOORD0,
  float4 v3 : TEXCOORD1,
  float4 v4 : TEXCOORD2,
  float3 v5 : TEXCOORD3,
  float4 v6 : TEXCOORD4,
  float4 v7 : COLOR1,
  float4 v8 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v3.w + cb0[6].z;
  r1.xy = float2(0.5, 0.5) / cb0[27].zw;
  r1.z = 0;
  r2.xyzw = -r1.xzzy + v2.xyxy;
  r1.xyzw = r1.xzzy + v2.xyxy;
  r3.xyzw = t0.Sample(s4_s, r2.xy).wxyz;
  r2.xyzw = t0.Sample(s4_s, r2.zw).xyzw;
  r3.z = r2.w;
  r2.xyzw = t0.Sample(s4_s, r1.xy).xyzw;
  r1.xyzw = t0.Sample(s4_s, r1.zw).xyzw;
  r3.w = r1.w;
  r3.y = r2.w;
  r0.xyzw = r0.xxxx + r3.xyzw;
  r0.xyzw = r0.xyzw + float4(-0.5, -0.5, -0.5, -0.5);
  r1.x = cb0[6].w + cb0[6].x;
  r1.x = max(r1.x, 0.01);
  r0.xyzw = r0.xyzw / r1.xxxx;
  r1.x = r1.x * cb0[6].y;
  r1.x = r1.x * cb0[28].x;
  r1.x = r1.x * -2;
  r0.xyzw = saturate(r0.xyzw + float4(0.5, 0.5, 0.5, 0.5));
  r2.xyzw = r0.xyzw * float4(2, 2, 2, 2) + float4(-1, -1, -1, -1);
  r2.xyzw = -abs(r2.xyzw) + float4(1, 1, 1, 1);
  r1.y = cb0[22].x * 0.5;
  r1.z = cmp(r1.y >= -r1.y);
  r1.y = frac(abs(r1.y));
  r1.y = r1.z ? r1.y : -r1.y;
  r1.y = cmp(r1.y >= 0.5);
  r0.xyzw = r1.yyyy ? r2.xyzw : r0.xyzw;
  r2.xyzw = r0.xyzw * float4(1.570796, 1.570796, 1.570796, 1.570796);
  r2.xyzw = sin(r2.xyzw);
  r2.xyzw = -r0.xyzw + r2.xyzw;
  r0.xyzw = cb0[7].yyyy * r2.xyzw + r0.xyzw;
  r1.y = -cb0[7].x + 1;
  r0.xyzw = min(r0.xyzw, r1.yyyy);
  r0.xz = r1.xx * r0.xz;
  r0.yz = r0.wy * r1.xx + -r0.zx;
  r0.xw = float2(-1, 1);
  r1.x = dot(r0.xy, r0.xy);
  r1.x = rsqrt(r1.x);
  r0.w = dot(r0.zw, r0.zw);
  r0.w = rsqrt(r0.w);
  r2.x = r0.w * r0.z;
  r2.yz = r0.ww * float2(1, 0);
  r0.z = 0;
  r0.xyz = r1.xxx * r0.xyz;
  r1.xyz = r0.xyz * r2.xyz;
  r0.xyz = r2.zxy * r0.yzx + -r1.xyz;
  r1.xy = cb0[2].xy * cb1[0].yy + v8.xy;
  r2.xyzw = t3.Sample(s2_s, r1.xy).xyzw;
  r1.xyzw = t1.Sample(s0_s, r1.xy).xyzw;
  r2.x = r2.w * r2.x;
  r2.xy = r2.xy * float2(2, 2) + float2(-1, -1);
  r0.w = dot(r2.xy, r2.xy);
  r0.w = min(r0.w, 1);
  r0.w = -r0.w + 1;
  r2.z = sqrt(r0.w);
  r0.w = -cb0[7].w + cb0[7].z;
  r3.xyzw = t0.Sample(s4_s, v2.xy).xyzw;
  r2.w = -r3.w + v3.z;
  r3.x = cb0[6].x * cb0[22].w;
  r3.x = r3.x * v3.y;
  r3.y = r3.x * 0.5;
  r3.x = min(r3.x, 1);
  r3.x = sqrt(r3.x);
  r3.z = saturate(r2.w * v3.y + r3.y);
  r2.w = r2.w * v3.y + -r3.y;
  r0.w = r3.z * r0.w + cb0[7].w;
  r0.xyz = -r2.xyz * r0.www + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.www * r0.xyz;
  r0.w = dot(v5.xyz, -r0.xyz);
  r0.w = r0.w + r0.w;
  r2.xyz = r0.xyz * r0.www + v5.xyz;
  r4.xyzw = t4.Sample(s3_s, r2.xyz).xyzw;
  r2.xyz = -cb0[8].xyz + cb0[9].xyz;
  r2.xyz = r3.zzz * r2.xyz + cb0[8].xyz;
  r0.w = r3.x * r3.z;
  r2.xyz = r2.xyz * r4.xyz;
  r3.xyz = v1.xyz * cb0[3].xyz;
  r1.xyz = r1.xyz * r3.xyz;
  r3.w = r1.w * cb0[3].w;
  r3.xyz = r1.xyz * r3.www;
  r1.xy = cb0[4].zw * cb1[0].yy + v8.zw;
  r1.xyzw = t2.Sample(s1_s, r1.xy).xyzw;
  r1.xyzw = r1.xyzw * cb0[5].xyzw;
  r1.xyz = r1.www * r1.xyz;
  r1.xyzw = -r3.xyzw + r1.xyzw;
  r1.xyzw = r0.wwww * r1.xyzw + r3.xyzw;
  r0.w = cb0[4].y * cb0[22].w;
  r3.x = r0.w * v3.y;
  r0.w = r0.w * v3.y + 1;
  r2.w = r3.x * 0.5 + r2.w;
  r0.w = saturate(r2.w / r0.w);
  r0.w = -r0.w + 1;
  r3.xyzw = r0.wwww * r1.xyzw;
  r0.w = -r1.w * r0.w + 1;
  r1.xyz = r2.xyz * r3.www;
  r2.x = sin(cb0[16].x);
  r4.x = cos(cb0[16].x);
  r2.y = r4.x;
  r2.z = -1;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r1.www * r2.xyz;
  r0.x = dot(r0.xyz, r2.xyz);
  r0.y = r0.z * r0.z;
  r0.z = max(r0.x, 0);
  r0.x = -r0.x * cb0[16].w + 1;
  r0.z = log2(r0.z);
  r0.z = r0.z * cb0[16].z;
  r0.z = exp2(r0.z);
  r2.xyz = r0.zzz * cb0[15].xyz;
  r2.xyz = r2.xyz * cb0[16].yyy;
  r2.xyz = r2.xyz * r3.www + r3.xyz;
  r2.xyz = r0.xxx * r2.xyz;
  r0.x = -cb0[17].x + 1;
  r0.x = r0.y * r0.x + cb0[17].x;
  r3.xyz = r2.xyz * r0.xxx + r1.xyz;
  r1.xyzw = t0.Sample(s4_s, v6.xy).xyzw;
  r0.x = saturate(r1.w * v6.z + -v6.w);
  r1.xyzw = r0.xxxx * v7.xyzw;
  r0.xyzw = r1.xyzw * r0.wwww + r3.xyzw;
  r1.xy = -cb0[26].xy + cb0[26].zw;
  r1.xy = r1.xy + -abs(v4.xy);
  r1.xy = saturate(r1.xy * v4.zw);
  r1.x = r1.y * r1.x;
  r0.xyzw = r0.xyzw * r1.xxxx;
  o0.xyzw = r0.xyzw * v1.wwww;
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
