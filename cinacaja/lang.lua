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

local function compile(character, size, rawsiz)
	size = size or 1
	rawsiz = rawsiz or 3
	if not cache[character] then
		cache[character] = {}
	end
	local new = cache[character][size] or newgraphics.newCanvas(rawsiz*size, rawsiz*size, {format="r16f"})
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

local function print(text, x, y, fontsize)
	ui.print(text, x, y)
end

lang.source = source
lang.get = get
lang.compile = compile
lang.print = print

return lang
