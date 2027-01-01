local prc = {}
prc.exe = {}
exe = prc.exe
exe.c = {}
exe.draw = {}

local function update()
	do
		local b = prc.button.draw
		ui.element.move(b, b.x*0.90 + b.originalX*0.10, b.y*0.95 + b.originalY*0.05)
	end
end

local function draw()
	graphics.clear(0.4, 0.7, 0.5)
	prc.button.draw()
	--prc.button.write()
end

local function init()
	ui.draw = draw
	ui.exec(graphics.clear, 0.2, 0.7, 0.5)
	ui.print("practice screen", 0, 0)
	ui.clickable.clear()
	
	graphics.setColor(0.4, 0.7, 0.5)
	
	prc.button = {}
	
	prc.button.draw = ui.element.button("Reading", ui.width/3, ui.height/2, {ui.intermission.run, exe.draw})
	ui.element.move(prc.button.draw, 0, ui.height)
	
	--prc.button.write = ui.element.button("Writing", ui.width/3 + 1*ui.width/12, ui.height/2--[[, exe.write.init]])
end

local function ready()
	ui.update = update
end

function exe.draw.update()
	
end

function exe.draw.draw()
	
end

function exe.draw.init(exercise)
	ui.exec(graphics.clear, 0.4, 0.7, 0.5)
	ui.clickable.clear()
	
	graphics.setColor(0.4, 0.7, 0.5)
end

local exercises = require("exercises")

prc.update = update
prc.draw = draw
prc.init = init
prc.ready = ready
prc.exercises = exercises

return prc