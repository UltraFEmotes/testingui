-- Simple Executor UI
-- Note: loadstring only works in executor environments, not regular Roblox games

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ==================== CREATE UI ====================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SimpleExecutor"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = playerGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 450, 0, 320)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(60, 60, 70)
MainStroke.Thickness = 1
MainStroke.Parent = MainFrame

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 35)
TitleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = TitleBar

-- Fix bottom corners of title bar
local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0, 10)
TitleFix.Position = UDim2.new(0, 0, 1, -10)
TitleFix.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
TitleFix.BorderSizePixel = 0
TitleFix.Parent = TitleBar

-- Title Text
local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(1, -80, 1, 0)
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "⚡ Simple Executor"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.TextSize = 16
TitleText.Font = Enum.Font.GothamBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

-- Minimize Button
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizeBtn.Position = UDim2.new(1, -65, 0.5, -15)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 190, 50)
MinimizeBtn.Text = "—"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 16
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.BorderSizePixel = 0
MinimizeBtn.Parent = TitleBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizeBtn

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -32, 0.5, -15)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

-- Script Container
local ScriptContainer = Instance.new("ScrollingFrame")
ScriptContainer.Name = "ScriptContainer"
ScriptContainer.Size = UDim2.new(1, -20, 1, -100)
ScriptContainer.Position = UDim2.new(0, 10, 0, 45)
ScriptContainer.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
ScriptContainer.BorderSizePixel = 0
ScriptContainer.ScrollBarThickness = 5
ScriptContainer.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 120)
ScriptContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
ScriptContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScriptContainer.Parent = MainFrame

local ContainerCorner = Instance.new("UICorner")
ContainerCorner.CornerRadius = UDim.new(0, 8)
ContainerCorner.Parent = ScriptContainer

local ContainerStroke = Instance.new("UIStroke")
ContainerStroke.Color = Color3.fromRGB(50, 50, 60)
ContainerStroke.Thickness = 1
ContainerStroke.Parent = ScriptContainer

-- Script TextBox
local ScriptBox = Instance.new("TextBox")
ScriptBox.Name = "ScriptBox"
ScriptBox.Size = UDim2.new(1, -15, 1, 0)
ScriptBox.Position = UDim2.new(0, 8, 0, 5)
ScriptBox.BackgroundTransparency = 1
ScriptBox.Text = ""
ScriptBox.PlaceholderText = "-- Enter your script here...\nprint('Hello World!')"
ScriptBox.TextColor3 = Color3.fromRGB(220, 220, 230)
ScriptBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 110)
ScriptBox.TextSize = 14
ScriptBox.Font = Enum.Font.Code
ScriptBox.TextXAlignment = Enum.TextXAlignment.Left
ScriptBox.TextYAlignment = Enum.TextYAlignment.Top
ScriptBox.MultiLine = true
ScriptBox.ClearTextOnFocus = false
ScriptBox.TextWrapped = true
ScriptBox.Parent = ScriptContainer

-- Button Container
local ButtonContainer = Instance.new("Frame")
ButtonContainer.Size = UDim2.new(1, -20, 0, 40)
ButtonContainer.Position = UDim2.new(0, 10, 1, -50)
ButtonContainer.BackgroundTransparency = 1
ButtonContainer.Parent = MainFrame

-- Execute Button
local ExecuteBtn = Instance.new("TextButton")
ExecuteBtn.Name = "ExecuteBtn"
ExecuteBtn.Size = UDim2.new(0.32, -5, 1, 0)
ExecuteBtn.Position = UDim2.new(0, 0, 0, 0)
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 127)
ExecuteBtn.Text = "▶ Execute"
ExecuteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExecuteBtn.TextSize = 14
ExecuteBtn.Font = Enum.Font.GothamBold
ExecuteBtn.BorderSizePixel = 0
ExecuteBtn.Parent = ButtonContainer

local ExecCorner = Instance.new("UICorner")
ExecCorner.CornerRadius = UDim.new(0, 8)
ExecCorner.Parent = ExecuteBtn

-- Clear Button
local ClearBtn = Instance.new("TextButton")
ClearBtn.Name = "ClearBtn"
ClearBtn.Size = UDim2.new(0.32, -5, 1, 0)
ClearBtn.Position = UDim2.new(0.34, 0, 0, 0)
ClearBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 85)
ClearBtn.Text = "🗑 Clear"
ClearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ClearBtn.TextSize = 14
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.BorderSizePixel = 0
ClearBtn.Parent = ButtonContainer

local ClearCorner = Instance.new("UICorner")
ClearCorner.CornerRadius = UDim.new(0, 8)
ClearCorner.Parent = ClearBtn

-- Copy Button
local CopyBtn = Instance.new("TextButton")
CopyBtn.Name = "CopyBtn"
CopyBtn.Size = UDim2.new(0.32, -5, 1, 0)
CopyBtn.Position = UDim2.new(0.68, 0, 0, 0)
CopyBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 160)
CopyBtn.Text = "📋 Copy"
CopyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyBtn.TextSize = 14
CopyBtn.Font = Enum.Font.GothamBold
CopyBtn.BorderSizePixel = 0
CopyBtn.Parent = ButtonContainer

local CopyCorner = Instance.new("UICorner")
CopyCorner.CornerRadius = UDim.new(0, 8)
CopyCorner.Parent = CopyBtn

-- ==================== FUNCTIONALITY ====================

-- Dragging
local dragging, dragInput, dragStart, startPos

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

TitleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

-- Hover Effects
local function AddHover(button, hoverColor, normalColor)
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.15), {BackgroundColor3 = hoverColor}):Play()
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.15), {BackgroundColor3 = normalColor}):Play()
    end)
end

AddHover(ExecuteBtn, Color3.fromRGB(0, 200, 150), Color3.fromRGB(0, 170, 127))
AddHover(ClearBtn, Color3.fromRGB(90, 90, 105), Color3.fromRGB(70, 70, 85))
AddHover(CopyBtn, Color3.fromRGB(100, 100, 190), Color3.fromRGB(80, 80, 160))
AddHover(CloseBtn, Color3.fromRGB(255, 100, 100), Color3.fromRGB(255, 70, 70))
AddHover(MinimizeBtn, Color3.fromRGB(255, 210, 80), Color3.fromRGB(255, 190, 50))

-- Execute Button (uses loadstring)
ExecuteBtn.MouseButton1Click:Connect(function()
    local scriptText = ScriptBox.Text
    
    if scriptText == "" then
        warn("[Executor] No script to execute!")
        return
    end
    
    local success, errorMsg = pcall(function()
        local func = loadstring(scriptText)
        if func then
            func()
        else
            error("Failed to compile script")
        end
    end)
    
    if success then
        print("[Executor] Script executed successfully!")
    else
        warn("[Executor] Error: " .. tostring(errorMsg))
    end
end)

-- Clear Button
ClearBtn.MouseButton1Click:Connect(function()
    ScriptBox.Text = ""
end)

-- Copy Button
CopyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(ScriptBox.Text)
        print("[Executor] Copied to clipboard!")
    else
        warn("[Executor] Clipboard not supported!")
    end
end)

-- Close Button
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Minimize Button
local minimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    local targetSize = minimized and UDim2.new(0, 450, 0, 35) or UDim2.new(0, 450, 0, 320)
    TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Size = targetSize}):Play()
end)
