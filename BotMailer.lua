local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BotMailer"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 300, 0, 180)
Frame.Position = UDim2.new(0.5, -150, 0.5, -90)
Frame.BackgroundColor3 = Color3.fromRGB(120, 0, 255)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Frame

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,45)
Title.BackgroundTransparency = 1
Title.Text = "Bot Mailer"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

-- Enable Button
local Button = Instance.new("TextButton")
Button.Size = UDim2.new(0.8,0,0,45)
Button.Position = UDim2.new(0.1,0,0.45,0)
Button.BackgroundColor3 = Color3.fromRGB(80,0,180)
Button.TextColor3 = Color3.fromRGB(255,255,255)
Button.Text = "Bot Mailer Enable"
Button.TextScaled = true
Button.Font = Enum.Font.GothamBold
Button.Parent = Frame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.Parent = Button

local Enabled = false

Button.MouseButton1Click:Connect(function()
    Enabled = not Enabled
    
    if Enabled then
        Button.Text = "Turn Off Bot Mailer"
    else
        Button.Text = "Bot Mailer Enable"
    end
end)

-- Minimize Button
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0,35,0,35)
Minimize.Position = UDim2.new(1,-40,0,5)
Minimize.BackgroundColor3 = Color3.fromRGB(70,0,150)
Minimize.Text = "-"
Minimize.TextColor3 = Color3.new(1,1,1)
Minimize.TextScaled = true
Minimize.Parent = Frame

local Minimized = false

Minimize.MouseButton1Click:Connect(function()
    Minimized = not Minimized
    
    if Minimized then
        Button.Visible = false
    else
        Button.Visible = true
    end
end)

-- Drag System
local Dragging = false
local DragStart
local StartPos

Frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 
    or input.UserInputType == Enum.UserInputType.Touch then
        
        Dragging = true
        DragStart = input.Position
        StartPos = Frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if Dragging and (input.UserInputType == Enum.UserInputType.MouseMovement 
    or input.UserInputType == Enum.UserInputType.Touch) then
        
        local Delta = input.Position - DragStart
        
        Frame.Position = UDim2.new(
            StartPos.X.Scale,
            StartPos.X.Offset + Delta.X,
            StartPos.Y.Scale,
            StartPos.Y.Offset + Delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 
    or input.UserInputType == Enum.UserInputType.Touch then
        Dragging = false
    end
end)
