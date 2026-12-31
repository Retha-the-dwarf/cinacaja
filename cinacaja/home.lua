local home = {}

local function update()
	--ui.clickable.refresh()
	ui.element.move(home.practiceButton, nil, home.practiceButton.y*0.95 + home.practiceButton.originalY*0.05)
end

--[[
	Ha torbiska karaktärer i bakgrunden av hemskärmen
	
	
--]]

local function draw()
	graphics.clear(0.4, 0.7, 0.5)
	graphics.print("home screen", 0, 0)
	home.practiceButton()
	
end

local function initdraw()
	graphics.clear(0.4, 0.7, 0.5)
	graphics.print("home screen", 0, 0)
	
end

local function init()
	ui.update = home.update
	ui.draw = home.draw
	
	ui.clickable.clear()
	ui.exec(home.initdraw)
	graphics.setColor(0.4, 0.7, 0.5)
	home.practiceButton = ui.element.button("practice", ui.width/2, ui.height/2, {ui.intermission.run, ui.practice})
	home.practiceButton.originalY = home.practiceButton.y
	home.practiceButton.y = ui.height
end

home.update = update
home.draw = draw
home.initdraw = initdraw
home.init = init

return home