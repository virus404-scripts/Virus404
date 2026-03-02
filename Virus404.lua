local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

local BG = Color3.fromRGB(18, 10, 30)
local MAIN = Color3.fromRGB(130, 80, 255)
local BTN = Color3.fromRGB(45, 25, 80)
local TXT = Color3.fromRGB(230, 230, 255)

local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "virus404_gui"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 300, 0, 470)
frame.Position = UDim2.new(0, 30, 0.25, 0)
frame.BackgroundColor3 = BG
frame.Active = true
frame.Draggable = true
frame.BorderSizePixel = 0

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundColor3 = MAIN
title.Text = "virus404 gui"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.BorderSizePixel = 0

Instance.new("UICorner", title).CornerRadius = UDim.new(0, 14)

local function Button(text, y)
	local b = Instance.new("TextButton", frame)
	b.Size = UDim2.new(1, -20, 0, 36)
	b.Position = UDim2.new(0, 10, 0, y)
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextScaled = true
	b.BackgroundColor3 = BTN
	b.TextColor3 = TXT
	b.BorderSizePixel = 0
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
	b.MouseEnter:Connect(function()
		b.BackgroundColor3 = MAIN
	end)
	b.MouseLeave:Connect(function()
		b.BackgroundColor3 = BTN
	end)
	return b
end

local function Box(text, y, def)
	local t = Instance.new("TextBox", frame)
	t.Size = UDim2.new(1, -20, 0, 32)
	t.Position = UDim2.new(0, 10, 0, y)
	t.PlaceholderText = text
	t.Text = def or ""
	t.Font = Enum.Font.Gotham
	t.TextScaled = true
	t.BackgroundColor3 = Color3.fromRGB(30,15,55)
	t.TextColor3 = TXT
	t.BorderSizePixel = 0
	Instance.new("UICorner", t).CornerRadius = UDim.new(0, 8)
	return t
end

local radiusBox = Box("Kill Radius (1-500)", 60, "100")
local killBtn = Button("Kill All NPC", 100)

killBtn.MouseButton1Click:Connect(function()
	local radius = math.clamp(tonumber(radiusBox.Text) or 100,1,500)
	for _,v in pairs(workspace:GetDescendants()) do
		if v:IsA("Model") and v ~= char and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
			if (v.HumanoidRootPart.Position - root.Position).Magnitude <= radius then
				v.Humanoid.Health = 0
			end
		end
	end
end)

local god = false
local godBtn = Button("GodMode : OFF", 145)

godBtn.MouseButton1Click:Connect(function()
	god = not god
	godBtn.Text = "GodMode : "..(god and "ON" or "OFF")
	if god then
		hum.MaxHealth = math.huge
		hum.Health = hum.MaxHealth
	end
end)

local flySpeedBox = Box("Fly Speed (1-500)", 190, "60")
local flyBtn = Button("Fly : OFF", 230)
local flying, bv, bg = false

flyBtn.MouseButton1Click:Connect(function()
	flying = not flying
	flyBtn.Text = "Fly : "..(flying and "ON" or "OFF")

	if flying then
		bv = Instance.new("BodyVelocity", root)
		bg = Instance.new("BodyGyro", root)
		bg.MaxTorque = Vector3.new(9e9,9e9,9e9)

		RunService.RenderStepped:Connect(function()
			if flying then
				local speed = math.clamp(tonumber(flySpeedBox.Text) or 60,1,500)
				bv.Velocity = hum.MoveDirection * speed
				bg.CFrame = workspace.CurrentCamera.CFrame
			end
		end)
	else
		if bv then bv:Destroy() end
		if bg then bg:Destroy() end
	end
end)

local wsBox = Box("WalkSpeed (16-500)", 275, "16")
Button("Apply WalkSpeed", 315).MouseButton1Click:Connect(function()
	hum.WalkSpeed = math.clamp(tonumber(wsBox.Text) or 16,16,500)
end)

local jpBox = Box("JumpPower (50-500)", 360, "50")
Button("Apply JumpPower", 400).MouseButton1Click:Connect(function()
	hum.JumpPower = math.clamp(tonumber(jpBox.Text) or 50,50,500)
end)

local tool = Instance.new("Tool")
tool.Name = "Click TP"
tool.RequiresHandle = false
tool.Activated:Connect(function()
	local mouse = player:GetMouse()
	if mouse.Hit then
		root.CFrame = mouse.Hit + Vector3.new(0,3,0)
	end
end)
tool.Parent = player.Backpack
