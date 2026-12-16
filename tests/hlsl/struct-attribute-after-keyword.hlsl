//TEST:SIMPLE(filecheck=CHECK): -target hlsl -profile lib_6_7 -stage raygeneration -entry rayGen

// HLSL source keeps the dxc form that places struct attributes after the
// `struct` keyword; only Slang source requires them before the keyword.

// CHECK: struct [raypayload]
// CHECK: float4 color{{.*}} : read(caller) : write(caller);

struct [raypayload] RayPayload
{
    float4 color : read(caller) : write(caller);
};

RaytracingAccelerationStructure sceneBVH;
RWTexture2D<float4> resultTexture;

[shader("raygeneration")]
void rayGen()
{
    RayDesc ray;
    ray.Origin = float3(0, 0, 0);
    ray.Direction = float3(0, 0, 1);
    ray.TMin = 0.001;
    ray.TMax = 10000.0;

    RayPayload payload = { float4(0, 0, 0, 0) };
    TraceRay(sceneBVH, RAY_FLAG_NONE, ~0, 0, 0, 0, ray, payload);

    resultTexture[DispatchRaysIndex().xy] = payload.color;
}
