-- ===== TOGGLE =====
if _G.AUTO_G then
	_G.AUTO_G = false
	print("AUTO G: OFF")
	return
end

_G.AUTO_G = true
print("AUTO G: ON")

-- ===============================
-- SERVICIOS
-- ===============================
local VirtualInputManager = game:GetService("VirtualInputManager")

-- CONFIG
local PRESS_DELAY = 0.05
local LOOP_DELAY = 60 -- segundos

-- ===== FUNCIÓN TECLA G =====
local function pressG()
	VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.G, false, game)
	task.wait(PRESS_DELAY)
	VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.G, false, game)
end

-- ===== LOOP =====
task.spawn(function()
	while _G.AUTO_G do
		pressG()

		-- esperar 60s (cancelable)
		for i = 1, LOOP_DELAY do
			if not _G.AUTO_G then return end
			task.wait(1)
		end
	end
end)
