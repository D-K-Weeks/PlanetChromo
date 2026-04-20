shader_type canvas_item;

uniform sampler2D mask_texture: hint_default_black;

void fragment() {
    vec4 world_color = texture(TEXTURE, UV);
    float mask_value = texture(mask_texture, SCREEN_UV).r; 

    float gray = dot(world_color.rgb, vec3(0.299, 0.587, 0.114));
    vec3 grayscale_color = vec3(gray);

    COLOR.rgb = mix(grayscale_color, world_color.rgb, mask_value);
    COLOR.a = world_color.a;
}
