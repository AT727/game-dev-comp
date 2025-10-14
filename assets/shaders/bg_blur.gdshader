shader_type canvas_item;

uniform float blur_amount : hint_range(0.0, 5.0) = 0.0;

void fragment() {
    vec2 pixel = TEXTURE_PIXEL_SIZE * blur_amount; // pixel offset scaled by blur_amount
    vec4 color = vec4(0.0);

    // 3x3 sample around the current pixel
    color += texture(TEXTURE, UV + vec2(-pixel.x, -pixel.y));
    color += texture(TEXTURE, UV + vec2(0.0, -pixel.y));
    color += texture(TEXTURE, UV + vec2(pixel.x, -pixel.y));

    color += texture(TEXTURE, UV + vec2(-pixel.x, 0.0));
    color += texture(TEXTURE, UV); // center pixel
    color += texture(TEXTURE, UV + vec2(pixel.x, 0.0));

    color += texture(TEXTURE, UV + vec2(-pixel.x, pixel.y));
    color += texture(TEXTURE, UV + vec2(0.0, pixel.y));
    color += texture(TEXTURE, UV + vec2(pixel.x, pixel.y));

    COLOR = color / 9.0;
}
