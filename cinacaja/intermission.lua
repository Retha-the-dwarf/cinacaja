local im = {}

im.time = -0.01
im.shader = graphics.newShader("imshader.glsl")


local function switch(endTable)
	if type(endTable)=="function" then endTable() end
	(endTable or im.endTable).init()
end

local function run(endTable, speed)
	endTable = type(endTable)=="string" and ui[endTable] or endTable
	ui.ready = endTable.ready
	local preExist = im.endTable ~= endTable
	
	im.endTable = endTable
	im.time = 0
	im.timeDelta = speed or 2
	return preExist
end

im.update = update
im.switch = switch
im.run = run

return im