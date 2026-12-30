
local c = {}
c.toggle = true
c.pixelsPerCell = 1
c.width = math.ceil(ui.width/c.pixelsPerCell)
c.height = math.ceil(ui.height/c.pixelsPerCell)
c.capacity = 256
local mask = ffi.new("uint8_t["..c.width.."]["..c.height.."]")
--c.shader = graphics.newShader("clickableshader.glsl")
local funcs = {}
ffi.cdef[[
	typedef struct { uint16_t i, x, y, w, h; } clickable;
]]
local list = ffi.new("clickable[?]", c.capacity)

local function fill(ID, X, Y, W, H)
	local W, H = W-1, H-1
	for x = X, W do
		for y = Y, H do
			mask[x][y] = ID
		end
	end
end

local ppc = c.pixelsPerCell

local function new(x, y, w, h, func)
	local i = 1--#c.funcs+1
	x,y,w,h = math.floor(x/ppc), math.floor(y/ppc), math.floor((x+w)/ppc), math.floor((y+h)/ppc)
	fill(i, x, y, w, h)
	funcs[i]=true and func
	list[i].i=i
	list[i].x=x
	list[i].y=y
	list[i].w=w
	list[i].h=h
	return true
end

local function clear()
	fill(0, 0, 0, c.width, c.height)
	for k in pairs(funcs) do
		funcs[k] = nil
	end
end

local function get(x, y)
	x, y = c.pos(x, y)
	local v = mask[x][y]
	return v~=0 and v or nil
end

local function pos(value, nextValue, ...)
	local f, F = math.floor, c.pixelsPerCell
	return f(value/F), nextValue and pos(nextValue, ...)
end

function c.ready()
	
end

c.tFuncMt = {}
function c.tFuncMt.__call(args)
	return args[1](unpack(args, 2, #args))
end

c.funcs = funcs
c.list = list
c.fill = fill
c.new = new
c.clear = clear
c.get = get
c.pos = pos


return c
