shader_type canvas_item;

// This 'uniform' allows GDScript and the Inspector to see this variable
uniform float intensity : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	// 1. Get the original color of the texture at the current pixel
	vec4 tex_color = texture(TEXTURE, UV);
    
	// 2. Calculate the grayscale value using standard luminance weights
	float gray = dot(tex_color.rgb, vec3(0.299, 0.587, 0.114));
    
	// 3. Mix between the original color and the gray version based on 'intensity'
	vec3 final_rgb = mix(tex_color.rgb, vec3(gray), intensity);
    
	// 4. Output the final color (preserving the original transparency/alpha)
	COLOR = vec4(final_rgb, tex_color.a);
}