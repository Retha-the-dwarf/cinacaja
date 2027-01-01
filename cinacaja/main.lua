
ui = {}

ui.debugMode = true

ffi = require("ffi")

graphics = love.graphics

function graphics.newIntShader(filename)
	return graphics.newShader("#pragma language glsl3"..love.filesystem.read("intshader.glsl")..love.filesystem.read(filename).."vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords){return itf(ieffect(fti(color), tex, ivec2(texture_coords*love_ScreenSize.xy), ivec2(screen_coords)));}")
end

ui.intermission = require("intermission")
ui.home = require("home")
ui.lang = require("lang")
ui.practice = require("practice")

ui.width, ui.height = graphics.getDimensions()

ui.clickable = require("clickable")
ui.element = require("element")

function ui.exec(func, ...)
	ui.canvas:renderTo(func, ...)
end

function ui.print(text, x, y)
	return ui.exec(graphics.print, text, x, y)
end

function love.load()
	ui.canvas = graphics.newCanvas()
	ui.exec(graphics.clear, 0, 0, 0)
	ui.print("Press <h> to start.")
end

function love.keypressed(key, scancode)
	if ui.debugMode and key=="h" then
		ui.intermission.run(ui.home)
	end
	if ui.keypressed then
		ui.keypressed(key, scancode)
	end
end

function love.mousepressed(x, y, button)
	if ui.click then
		ui.click(x, y, button)
	end
	if ui.clickable.toggle then
		local ID = ui.clickable.get(x,y)
		if ID then
			ui.clickable.funcs[ID](x,y,button)
		end
	end
end

function love.update()
	if ui.update then
		ui.update()
	end
	local im = ui.intermission
	if im.time > 75 then
		im.timeDelta = -im.timeDelta
		graphics.setShader()
		im.switch()
	end
end

function love.draw()
	
	if ui.draw then ui.exec(ui.draw) end
	
	if ui.intermission.time>=0 then
		ui.intermission.shader:send("time", ui.intermission.time)
		graphics.setShader(ui.intermission.shader)
		ui.intermission.time = ui.intermission.time + ui.intermission.timeDelta
	end
	if ui.intermission.time<0 then
		ui.intermission.time = 0
		ui.intermission.timeDelta = 0
		if ui.ready then ui.ready() end
	end
	graphics.draw(ui.canvas)
	graphics.setShader()
	
	if love.keyboard.isDown("m") and ui.debugMode then
		--ui.clickable.fill(5, 25, 25, 30, 30)
		for x = 0, ui.width-1 do
			for y = 0, ui.height-1 do
				local ID = ui.clickable.get(x,y)
				if ID then
					if ui.clickable.funcs[ID or 0] then
						love.graphics.setColor(1,1,1)
						else
						love.graphics.setColor(1,0,0)
					end
					graphics.points(x,y)
				end
			end
		end
		graphics.setColor(1,1,1)
	end
end

if ui.debugMode then --Cleanup code because I keep forgetting to close the program between iterations.
	local update, draw, countdown
	blockAutoClose = true
	function love.focus(focus)
		if not focus then
			if blockAutoClose then
				return
			end
			update, draw, countdown = love.update, love.draw, 0
			love.update = function()
				countdown = countdown + 0.1
				if countdown >= ui.height then
					love.event.quit()
				end
			end
			love.draw = function()
				graphics.draw(ui.canvas)
				graphics.setColor(0,0,0)
				graphics.rectangle("fill", 0, 0, ui.width, countdown)
				graphics.setColor(1,1,1)
			end
		end
		if focus then
			love.update, love.draw = update or love.update, draw or love.draw
			blockAutoClose = false
		end
	end
end



