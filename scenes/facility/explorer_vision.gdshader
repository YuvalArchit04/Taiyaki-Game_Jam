shader_type canvas_item;

uniform float radius = 0.02;
uniform float softness = 0.30;

void fragment() {
    vec2 center = vec2(0.5, 0.5);
    vec2 offset = UV - center;

    offset.x *= SCREEN_PIXEL_SIZE.y / SCREEN_PIXEL_SIZE.x;

    float dist = length(offset);
    float darkness = smoothstep(radius, radius + softness, dist);

    COLOR = vec4(0.0, 0.0, 0.0, darkness);
}