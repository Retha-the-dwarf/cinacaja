local e = {}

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

e.new = new
e.move = move

return e