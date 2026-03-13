--------------------------------------------------
-- TOGGLE
--------------------------------------------------
if getgenv().STREAK_ESP then
	getgenv().STREAK_ESP = false

	for _,v in pairs(workspace:GetDescendants()) do
		if v.Name == "StreakBillboard" then
			v:Destroy()
		end
	end

	return
end

getgenv().STREAK_ESP = true

--------------------------------------------------

local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local live = workspace:WaitForChild("Live")

-- Función para mostrar texto de Streak
local function putStreakText(model, streakValue)

	if not getgenv().STREAK_ESP then return end

	local head = model:FindFirstChild("Head")
	if not head then return end
	if model.Name == lp.Name then return end

	local bb = head:FindFirstChild("StreakBillboard")

	if not bb then

		bb = Instance.new("BillboardGui")
		bb.Name = "StreakBillboard"
		bb.Adornee = head
		bb.Size = UDim2.new(0,120,0,50)
		bb.StudsOffset = Vector3.new(0,2.5,0)
		bb.AlwaysOnTop = true
		bb.Parent = head

		local txt = Instance.new("TextLabel")
		txt.Name = "StreakText"
		txt.Size = UDim2.fromScale(1,1)
		txt.BackgroundTransparency = 1
		txt.Text = "Streak "..streakValue
		txt.TextScaled = true
		txt.Font = Enum.Font.GothamBold
		txt.TextColor3 = Color3.fromRGB(255,255,0)
		txt.TextStrokeTransparency = 0
		txt.TextStrokeColor3 = Color3.fromRGB(0,0,0)
		txt.Parent = bb

	else

		local txt = bb:FindFirstChild("StreakText")
		if txt then
			txt.Text = "Streak "..streakValue
		end

	end

end

-- remover
local function removeStreakText(model)

	local head = model:FindFirstChild("Head")
	if head then
		local bb = head:FindFirstChild("StreakBillboard")
		if bb then
			bb:Destroy()
		end
	end

end

-- vigilar modelo
local function watchPlayerModel(model)

	task.spawn(function()

		while model.Parent and getgenv().STREAK_ESP do

			local hasCounter = false

			for _,desc in pairs(model:GetDescendants()) do
				if desc.Name == "Counter" then
					hasCounter = true
					break
				end
			end

			if hasCounter and _G.DEATH_COUNTER then
				removeStreakText(model)
			else
				local streak = model:GetAttribute("CurrentStreak") or 0
				putStreakText(model,streak)
			end

			task.wait(0.1)

		end

	end)

end

--------------------------------------------------
-- inicial
--------------------------------------------------

for _,model in pairs(live:GetChildren()) do

	if Players:FindFirstChild(model.Name) and model.Name ~= lp.Name then
		watchPlayerModel(model)
	end

end

--------------------------------------------------
-- nuevos modelos
--------------------------------------------------

live.ChildAdded:Connect(function(model)

	if not getgenv().STREAK_ESP then return end

	if Players:FindFirstChild(model.Name) and model.Name ~= lp.Name then
		watchPlayerModel(model)
	end

end)
