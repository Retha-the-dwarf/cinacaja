function love.conf(t)
	do
		local w = t.window
		w.vsync = true
		--w.width = 1920
		--w.height = 1080
		--w.borderless = true
		--w.resizable = true
		w.title = "Cinacaja"
	end
	do
		local m = t.modules
		m.joystick = false
		m.physics = false
		m.video = false
	end
end
