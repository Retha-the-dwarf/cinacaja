vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords)
{
	vec3 pixel = Texel(tex, texture_coords).rgb;
	vec2 output = vec2(pixel.b*pixel.g, pixel.b*pixel.r);
	return vec4(output, pixel.b, 1);
}