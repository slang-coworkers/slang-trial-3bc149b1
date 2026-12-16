// struct-attribute-after-keyword.slang

// Attributes on a struct belong in the modifier list before the `struct`
// keyword; Slang source must not accept them after the keyword.

//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

struct [raypayload] RayPayload
/*CHECK:
       ^ E20019
       ^ attributes must be placed before the 'struct' keyword
*/
{
    float4 color : read(caller) : write(caller);
};

public struct [raypayload] PublicRayPayload
/*CHECK:
              ^ E20019
              ^ attributes must be placed before the 'struct' keyword
*/
{
    float4 color : read(caller) : write(caller);
};
