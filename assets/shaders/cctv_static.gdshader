shader_type canvas_item;

void fragment() {
    float noise = fract(sin(dot(UV + TIME, vec2(12.9898, 78.233))) * 43758.5453);
    COLOR = vec4(vec3(noise), 1.0);
}