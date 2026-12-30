local e = {}
local c = ui.clickable

e.eFuncMt = {}
function e.eFuncMt.__call(args)
	return graphics.draw(args.canvas, args.x, args.y)
end

local function new(canvas, x, y, ID)
	local new = {
		canvas=canvas,
		x=x,
		y=y,
		ID=ID
	}
	setmetatable(new, e.eFuncMt)
	return new
end

local function move(element)
	
end

local function button(text, x, y, func, xMargin, yMargin)
	xMargin = xMargin or 5
	yMargin = yMargin or xMargin
	local r,g,b,a = graphics.getColor()
	local font = graphics.getFont()
	x = x-xMargin
	y = y-yMargin
	local width, height = font:getWidth(text)+xMargin*2, font:getHeight()+yMargin*2
	if type(func)=="table" then
		setmetatable(func, c.tFuncMt)
	end
	
	local new = graphics.newCanvas(width+10, height+10)
	
	new:renderTo(function()
		graphics.setColor(r*1.1, g*1.1, b*1.1)
		graphics.rectangle("fill", 0, 0, width+10, height+10, 25, 7.5)
		graphics.setColor(r*0.9, g*0.9, b*0.9)
		graphics.rectangle("fill", xMargin, yMargin, width, height, 20, 2.5)
		graphics.setColor(1,1,1)
		graphics.print(text, 5+xMargin/2, 5+yMargin/2)
	end)
	
	local newID = c.new(x-5-width/2, y-5-height/2, width+10, height+10, func)
	
	return e.new(new,x-width/2-5,y-height/2-5,newID)
end

e.new = new
e.move = move
e.button = button

return e