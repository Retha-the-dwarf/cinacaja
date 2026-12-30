#pragma language glsl3

uniform int time;

vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords)
{
	if (time==0) return Texel(tex, texture_coords);
	vec4 pixel = Texel(tex, texture_coords);
	if(int(screen_coords.x+screen_coords.y/2)%60 < time)
		pixel = vec4(0,0,0,255);
	return pixel;
}

