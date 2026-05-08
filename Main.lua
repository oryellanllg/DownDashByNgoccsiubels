local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
if CoreGui:FindFirstChild("NotifyUI") then CoreGui.NotifyUI:Destroy() end
local sg = Instance.new("ScreenGui")
sg.Name = "NotifyUI"
sg.Parent = CoreGui
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 40)
frame.Position = UDim2.new(1, 150, 1, -20) 
frame.AnchorPoint = Vector2.new(1, 1)
frame.BackgroundColor3 = Color3.fromRGB(255, 105, 180) -- Màu hồng
frame.BackgroundTransparency = 0.4
frame.BorderSizePixel = 0
frame.Parent = sg

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = frame

local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, 0, 1, 0)
label.BackgroundTransparency = 1
label.Text = "Down-dash script made by Ngocc"
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.TextSize = 18
label.Font = Enum.Font.GothamBold
label.Parent = frame
local tweenIn = TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local tweenOut = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local goalIn = {Position = UDim2.new(1, -20, 1, -20)}
TweenService:Create(frame, tweenIn, goalIn):Play()

task.wait(3)
local goalOut = {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -20, 1, -10)
}
local fadeOut = TweenService:Create(frame, tweenOut, goalOut)
TweenService:Create(label, tweenOut, {TextTransparency = 1}):Play()
fadeOut:Play()

fadeOut.Completed:Connect(function()
    sg:Destroy()
end)
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

if CoreGui:FindFirstChild("DashGui") then CoreGui.DashGui:Destroy() end

local sg = Instance.new("ScreenGui")
sg.Name = "DashGui"
sg.Parent = CoreGui

local isEnabled = true 
local boostPower = 200
local isHoldingShift = false
local isVisible = true
local defaultGravity = workspace.Gravity
local connection 

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 170)
mainFrame.Position = UDim2.new(0.5, -140, 0.4, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
mainFrame.BackgroundTransparency = 1 
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = sg

Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 5)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextTransparency = 1
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(255, 20, 147)
title.BackgroundTransparency = 1
title.Text = "Downdash script made by Ngocc"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.Parent = mainFrame
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local statusBtn = Instance.new("TextButton")
statusBtn.Size = UDim2.new(0.8, 0, 0, 30)
statusBtn.Position = UDim2.new(0.1, 0, 0.28, 0)
statusBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
statusBtn.BackgroundTransparency = 1
statusBtn.Text = "Status: ON"
statusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
statusBtn.TextTransparency = 1
statusBtn.Font = Enum.Font.GothamBold
statusBtn.TextSize = 14
statusBtn.Parent = mainFrame
Instance.new("UICorner", statusBtn).CornerRadius = UDim.new(0, 6)

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, 0, 0, 25)
speedLabel.Position = UDim2.new(0, 0, 0.52, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed: 200"
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.TextTransparency = 1
speedLabel.Font = Enum.Font.GothamMedium
speedLabel.TextSize = 14
speedLabel.Parent = mainFrame

local sliderBack = Instance.new("Frame")
sliderBack.Size = UDim2.new(0.8, 0, 0, 6)
sliderBack.Position = UDim2.new(0.1, 0, 0.82, 0)
sliderBack.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sliderBack.BackgroundTransparency = 1
sliderBack.Parent = mainFrame
Instance.new("UICorner", sliderBack)

local sliderBtn = Instance.new("TextButton")
sliderBtn.Size = UDim2.new(0, 16, 0, 16)
sliderBtn.Position = UDim2.new(0.5, -8, 0.5, -8)
sliderBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sliderBtn.BackgroundTransparency = 1
sliderBtn.Text = ""
sliderBtn.Parent = sliderBack
Instance.new("UICorner", sliderBtn).CornerRadius = UDim.new(1, 0)

local function fadeGUI(show, duration)
    local d = duration or 0.5
    local targetTrans = show and 0.3 or 1
    local targetTextTrans = show and 0 or 1
    local tweenInfo = TweenInfo.new(d, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    if show then mainFrame.Visible = true end
    TweenService:Create(mainFrame, tweenInfo, {BackgroundTransparency = targetTrans}):Play()
    TweenService:Create(title, tweenInfo, {BackgroundTransparency = (show and 0.2 or 1), TextTransparency = targetTextTrans}):Play()
    TweenService:Create(statusBtn, tweenInfo, {BackgroundTransparency = (show and 0.1 or 1), TextTransparency = targetTextTrans}):Play()
    TweenService:Create(speedLabel, tweenInfo, {TextTransparency = targetTextTrans}):Play()
    TweenService:Create(sliderBack, tweenInfo, {BackgroundTransparency = (show and 0.5 or 1)}):Play()
    TweenService:Create(sliderBtn, tweenInfo, {BackgroundTransparency = (show and 0 or 1)}):Play()
    TweenService:Create(closeBtn, tweenInfo, {TextTransparency = targetTextTrans}):Play()
    if not show then task.delay(d, function() if not isVisible then mainFrame.Visible = false end end) end
end

fadeGUI(true, 1.2)

local function cleanup()
    isEnabled = false
    isVisible = false
    fadeGUI(false, 0.4)
    if connection then connection:Disconnect() end 
    workspace.Gravity = defaultGravity 
    task.wait(0.4)
    sg:Destroy()
end

closeBtn.MouseButton1Click:Connect(cleanup)

statusBtn.MouseButton1Click:Connect(function()
    isEnabled = not isEnabled
    statusBtn.Text = isEnabled and "Status: ON" or "Status: OFF"
    statusBtn.BackgroundColor3 = isEnabled and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(200, 50, 50)
    if not isEnabled then workspace.Gravity = defaultGravity end
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.H then
        isVisible = not isVisible
        fadeGUI(isVisible, 0.5)
    end
end)

local dragging = false
sliderBtn.MouseButton1Down:Connect(function() dragging = true end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

RunService.RenderStepped:Connect(function()
    if dragging and isVisible then
        local mousePos = UserInputService:GetMouseLocation().X
        local sliderX = sliderBack.AbsolutePosition.X
        local sliderWidth = sliderBack.AbsoluteSize.X
        local percentage = math.clamp((mousePos - sliderX) / sliderWidth, 0, 1)
        sliderBtn.Position = UDim2.new(percentage, -8, 0.5, -8)
        boostPower = math.floor(100 + (percentage * 200))
        speedLabel.Text = "Speed: " .. tostring(boostPower)
    end
end)

local player = Players.LocalPlayer
UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.LeftShift then isHoldingShift = true end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.LeftShift then isHoldingShift = false end
end)

connection = RunService.Stepped:Connect(function()
    if isEnabled then
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if isHoldingShift and root then
            local cam = workspace.CurrentCamera
            local look = cam.CFrame.LookVector
            local dir = Vector3.new(look.X, 0, look.Z).Unit
            root.AssemblyLinearVelocity = Vector3.new(dir.X * boostPower, root.AssemblyLinearVelocity.Y, dir.Z * boostPower)
        end
        if workspace.Gravity ~= 50 then workspace.Gravity = 50 end
    end
end)
