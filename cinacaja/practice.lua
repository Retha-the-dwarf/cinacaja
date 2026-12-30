local prc = {}

local function update()
	
end

local function draw()
	
end

local function init()
	ui.update, ui.draw = update, draw
	ui.exec(graphics.clear, 0.2, 0.7, 0.5)
	ui.print("practice screen", 0, 0)
	ui.clickable.clear()
end

local exercises = require("exercises")

prc.update = update
prc.draw = draw
prc.init = init

return prc