vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords)
{
	if(Texel(tex, texture_coords).a>0.0)
	{
		return color;
	}
	discard;
}