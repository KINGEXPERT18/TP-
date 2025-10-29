local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

pcall(function() LocalPlayer.PlayerGui.TeleportGui:Destroy() end)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeleportGui"
screenGui.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")
screenGui.ResetOnSpawn = false

local toggleBtn = Instance.new("TextButton")
toggleBtn.Parent = screenGui
toggleBtn.Size = UDim2.new(0, 44, 0, 44)
toggleBtn.Position = UDim2.new(1, -54, 0, 10)
toggleBtn.AnchorPoint = Vector2.new(0,0)
toggleBtn.Text = "😶‍🌫️"
toggleBtn.BackgroundColor3 = Color3.fromRGB(30,144,255)
toggleBtn.TextColor3 = Color3.fromRGB(255,255,255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextSize = 32
toggleBtn.BorderSizePixel = 0
toggleBtn.Name = "ToggleTeleport"
toggleBtn.AutoButtonColor = true

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 270, 0, 370)
frame.Position = UDim2.new(0.5, -135, 0.5, -185)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.BorderSizePixel = 0
frame.Visible = false
frame.Active = true
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 42)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Teleport ke Pemain"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 22
title.Parent = frame

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 24)
subtitle.Position = UDim2.new(0, 0, 0, 38)
subtitle.BackgroundTransparency = 1
subtitle.Text = "By EXPERT"
subtitle.TextColor3 = Color3.fromRGB(0, 200, 255)
subtitle.Font = Enum.Font.SourceSansBold
subtitle.TextSize = 18
subtitle.Parent = frame

local playersFrame = Instance.new("ScrollingFrame")
playersFrame.Position = UDim2.new(0, 0, 0, 68)
playersFrame.Size = UDim2.new(1, 0, 1, -73)
playersFrame.BackgroundTransparency = 1
playersFrame.CanvasSize = UDim2.new(0,0,0,0)
playersFrame.ScrollBarThickness = 6
playersFrame.Parent = frame

local function updatePlayerList()
    playersFrame:ClearAllChildren()
    local y = 0
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, -10, 0, 38)
            btn.Position = UDim2.new(0, 5, 0, y)
            btn.BackgroundColor3 = Color3.fromRGB(60,60,60)
            btn.TextColor3 = Color3.fromRGB(255,255,255)
            btn.Font = Enum.Font.SourceSans
            btn.TextSize = 18
            btn.Text = player.Name
            btn.BorderSizePixel = 0
            btn.Parent = playersFrame
            btn.MouseButton1Click:Connect(function()
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local char = LocalPlayer.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        char.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame + Vector3.new(3,0,3)
                    end
                end
            end)
            y = y + 42
        end
    end
    playersFrame.CanvasSize = UDim2.new(0, 0, 0, y)
end

updatePlayerList()
Players.PlayerAdded:Connect(updatePlayerList)
Players.PlayerRemoving:Connect(updatePlayerList)

toggleBtn.MouseButton1Click:Connect(function()
    frame.Visible = not frame.Visible
end)

local UserInputService = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
