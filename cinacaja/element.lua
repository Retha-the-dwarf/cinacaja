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
		X=canvas:getWidth(),
		Y=canvas:getHeight(),
		ID=type(ID)=="number" and ID or nil
	}
	setmetatable(new, e.eFuncMt)
	return new
end

local function move(element, X, Y)
	element.x = X or element.x
	element.y = Y or element.y
	if element.ID then
		local l, L = c.list, element.ID
		
		c.fillProxy(L, 0)
		local x,y,w,h = element.x, element.y, element.x + element.canvas:getWidth(), element.y + element.canvas:getHeight()
		x,y,w,h=c.pos(x,y,w,h)
		l[L].x, l[L].y, l[L].X, l[L].Y = x,y,w,h
		assert(l[L].x==x, "x"..l[L].x.."|"..x)
		assert(l[L].y==y, "y"..l[L].y.."|"..y)
		assert(l[L].X==w, "X"..l[L].X.."|"..w)
		assert(l[L].Y==h, "Y"..l[L].Y.."|"..h)
		c.fill(L, l[L].x, l[L].y, l[L].X, l[L].Y)
	end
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
	assert(func)
	local newID = c.new(x - 5 - width/2, y - 5 - height/2, width+10, height+10, func)
	local returnValue = e.new(new, x - width/2-5, y - height/2-5, newID)
	returnValue.originalX = returnValue.x
	returnValue.originalY = returnValue.y
	return returnValue
end

e.new = new
e.move = move
e.button = button

return e