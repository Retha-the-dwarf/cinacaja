local im = {}

im.time = -1
im.shader = graphics.newShader("imshader.glsl")

local function update()
	if im.time > 75 then
		im.timeDelta = -im.timeDelta
		graphics.setShader()
		im.switch()
	end
end
local function switch(endTable)
	if type(endTable)=="function" then endTable() end
	(endTable or im.endTable).init()
end

local function run(endTable, speed)
	endTable = type(endTable)=="string" and ui[endTable] or endTable
	local preExist = im.endTable ~= endTable
	im.endTable, ui.update, ui.draw = endTable, update, draw
	im.time = 0
	im.timeDelta = speed or 1
	return preExist
end

im.update = update
im.switch = switch
im.run = run

return im