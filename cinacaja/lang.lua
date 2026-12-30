local lang = {}

--[[
	wuoaei		vowels
	pbnmfrtj	frontal consonants
	kgxmhldj	rearal consonants
	qzyv		poles
--]]

local cache = {}

local source = {
	w={
		0,0,
		-1,-1,
		1,-1,
		-1,1,
	},
}

local function get(character, size)
	size = size or 1
	
end

local function compile(character, size)
	size = size or 1
	if not cache[character] then
		cache[character] = {}
	end
	local new = cache[character][size] or newgraphics.newCanvas(3*size, 3*size, {format="r16f"})
	new:renderTo(function()
		graphics.clear(0,0,0,0)
		graphics.setLineStyle("rough")
		graphics.setLineJoin("bevel")
		graphics.push()
		graphics.translate(1,1)
		graphics.scale(size, size)
		graphics.line(table.unpack(source[character]))
		graphics.pop()
	end)
	return new
end


lang.compile = compile
lang.source = source

return lang
