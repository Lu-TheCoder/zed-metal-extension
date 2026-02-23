#include <metal_stdlib>

using namespace metal;

#include "shader_interface.h"

struct VertexInput {
    float2 position [[attribute(VertexAttributeIndex_Basic_Position)]];
    float2 uv [[attribute(VertexAttributeIndex_Basic_Colour)]];
};

struct ShaderInOut {
    float4 position [[position]];
    float2 uv;
};

vertex ShaderInOut vert(VertexInput in [[stage_in]],
                        constant Uniforms& uniforms [[buffer(VertexBufferIndex_Uniforms)]],
                        constant Transform& transform [[buffer(VertexBufferIndex_Transform)]],
                        unsigned int instance_id [[instance_id]])
{
    ShaderInOut out;
    float4 pos = float4(in.position, 1.0);
    out.position = uniforms.projection_matrix * uniforms.view_matrix  * transform.model_matrix * pos;
    out.uv = in.uv;
    return out;
}

constexpr sampler textureSampler (mag_filter::linear, min_filter::linear);

float screenPxRange(ShaderInOut in, texture2d<half> texture) {
    const float pxRange = 4.0;
    float2 unitRange = float2(pxRange) / float2(texture.get_width(), texture.get_height());
    float2 screenTexSize = 1.0 / fwidth(in.uv);
    return max(0.5*dot(unitRange, screenTexSize), 1.0);
}

fragment float4 frag(ShaderInOut in [[stage_in]],
                    texture2d<half> texture [[texture(0)]])
{

    // Fetch the MSDF texture value
    half3 msd = texture.sample(textureSampler, in.uv).rgb;

    // Calculate the median of the MSDF channels (representing the signed distance field)
    float sd = max(min(msd.r, msd.g), min(max(msd.r, msd.g), msd.b));

    // Compute the screen pixel distance
    // Map the SD value from [-1, 1] to pixel space
    float screenPxDistance = screenPxRange(in, texture) * (sd - 0.5);

    // Calculate the opacity, ensuring it's between 0.0 and 1.0
    float opacity = clamp(screenPxDistance + 0.5, 0.0, 1.0);
    if(opacity == 0.0){
        return float4(0);
    }

    float4 out_color = mix(float4(0,0,0,1.0f), float4(1.0, 1.0, 1.0, 1.0), opacity);
    if(out_color.a == 0.0){
        return float4(0);
    }
    // Mix the background and foreground colors based on the opacity value
    return out_color;
}
