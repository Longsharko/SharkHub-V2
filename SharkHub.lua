-- Shark Hub V2 🦈 Full Edition – Không cần key

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- 🧩 GUI
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "SharkHubUI"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 300, 0, 400)
frame.Position = UDim2.new(0.5, -150, 0.5, -200)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 50)
title.Text = "🦈 Shark Hub V2"
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundTransparency = 1

local yPos = 60
local function createButton(text, callback)
	local btn = Instance.new("TextButton", frame)
	btn.Size = UDim2.new(0.8, 0, 0, 35)
	btn.Position = UDim2.new(0.1, 0, 0, yPos)
	btn.Text = text
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 14
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
	btn.MouseButton1Click:Connect(callback)
	yPos += 40
end

-- ⚔️ Auto Farm
local autoFarm = false
createButton("⚔️ Auto Farm", function()
	autoFarm = not autoFarm
	if autoFarm then
		task.spawn(function()
			while autoFarm do
				for _, mob in pairs(workspace.Enemies:GetChildren()) do
					if mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
						hrp.CFrame = mob.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
						game:GetService("VirtualInputManager"):SendKeyEvent(true, "Z", false, game)
						wait(0.2)
					end
				end
				wait(1)
			end
		end)
	end
end)

-- 🍇 ESP Trái Ác Quỷ
createButton("🍇 ESP Trái Ác Quỷ", function()
	for _, v in pairs(workspace:GetDescendants()) do
		if v:IsA("Tool") and v:FindFirstChild("Handle") then
			local bill = Instance.new("BillboardGui", v.Handle)
			bill.Size = UDim2.new(0, 100, 0, 40)
			bill.AlwaysOnTop = true
			local txt = Instance.new("TextLabel", bill)
			txt.Size = UDim2.new(1, 0, 1, 0)
			txt.Text = "🍍 TRÁI ÁC QUỶ"
			txt.TextColor3 = Color3.new(1, 0, 0)
			txt.BackgroundTransparency = 1
			txt.TextScaled = true
		end
	end
end)

-- 🌊 Sea Event cơ bản
local seaEvent = false
createButton("🌊 Sea Event", function()
	seaEvent = not seaEvent
	if seaEvent then
		task.spawn(function()
			while seaEvent do
				for _, obj in pairs(workspace:GetChildren()) do
					if obj.Name:find("SeaBeast") and obj:FindFirstChild("Humanoid") and obj.Humanoid.Health > 0 then
						hrp.CFrame = obj.HumanoidRootPart.CFrame * CFrame.new(0, 0, 10)
						game:GetService("VirtualInputManager"):SendKeyEvent(true, "C", false, game)
						wait(0.2)
					end
				end
				wait(2)
			end
		end)
	end
end)

-- 🧬 Auto Haki
local autoHaki = false
createButton("🧬 Auto Haki", function()
	autoHaki = not autoHaki
	if autoHaki then
		task.spawn(function()
			while autoHaki do
				local remote = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes"):FindFirstChild("CommF_")
				if remote then
					remote:InvokeServer("Buso")
				end
				wait(5)
			end
		end)
	end
end)

-- 💾 Lưu & Tải trạng thái
local settings = {}
createButton("💾 Lưu trạng thái", function()
	settings = {
		autoFarm = autoFarm,
		seaEvent = seaEvent,
		autoHaki = autoHaki
	}
end)

createButton("🔄 Tải lại trạng thái", function()
	autoFarm = settings.autoFarm or false
	seaEvent = settings.seaEvent or false
	autoHaki = settings.autoHaki or false
end)

-- 🧹 Clear Lag
createButton("🧹 Clear Lag", function()
	for _, v in pairs(workspace:GetChildren()) do
		if v:IsA("Tool") or v:IsA("Part") or v:IsA("MeshPart") then
			v:Destroy()
		end
	end
end)

-- 💤 Anti AFK
createButton("💤 Anti AFK", function()
	local vu = game:GetService("VirtualUser")
	player.Idled:Connect(function()
		vu:Button2Down(Vector2.new())
		wait(1)
		vu:Button2Up(Vector2.new())
	end)
end)

-- ✅ Thông báo hoàn tất
game.StarterGui:SetCore("SendNotification", {
	Title = "✅ Shark Hub V2 Loaded",
	Text = "Phiên bản đầy đủ đã sẵn sàng!",
	Duration = 6
})
