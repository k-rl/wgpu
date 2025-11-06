struct VertexInput {
    @location(0) pos: vec3<f32>,
    @location(1) texture_pos: vec2<f32>,
};

struct VertexOutput {
    @builtin(position) pos: vec4<f32>,
    @location(0) texture_pos: vec2<f32>,
};

@vertex
fn vs_main(in: VertexInput) -> VertexOutput {
    var out: VertexOutput;
    out.pos = vec4<f32>(in.pos, 1.0);
    out.texture_pos = in.texture_pos;
    return out;
}

@group(0)
@binding(0)
var TEXTURE: texture_2d<f32>;

@group(0)
@binding(1)
var SAMPLER: sampler;

@fragment
fn fs_main(in: VertexOutput) -> @location(0) vec4<f32> {
    return textureSample(TEXTURE, SAMPLER, in.texture_pos);
}
