local Library = {}

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

function Library:CreateWindow(title, size)
    local gui = Instance.new("ScreenGui")
    gui.Name = "OldSchoolUI"
    gui.ResetOnSpawn = false
    gui.Parent = LP:WaitForChild("PlayerGui")

    local main = Instance.new("Frame")
    main.Size = size or UDim2.new(0, 400, 0, 300)
    main.Position = UDim2.new(0.5, -200, 0.5, -150)
    main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    main.BorderColor3 = Color3.fromRGB(0, 0, 0)
    main.Parent = gui

    local top = Instance.new("Frame")
    top.Size = UDim2.new(1, 0, 0, 28)
    top.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    top.BorderColor3 = Color3.fromRGB(0, 0, 0)
    top.Parent = main

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -10, 1, 0)
    titleLabel.Position = UDim2.new(0, 5, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title or "Old UI"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Font = Enum.Font.SourceSans
    titleLabel.TextSize = 14
    titleLabel.Parent = top

    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -10, 1, -38)
    content.Position = UDim2.new(0, 5, 0, 33)
    content.BackgroundTransparency = 1
    content.Parent = main

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.Parent = content

    local dragging = false
    local dragStart, startPos

    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
        end
    end)

    top.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    local Window = {}

    function Window:AddSection(text)
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 0, 20)
        label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        label.BorderColor3 = Color3.fromRGB(0, 0, 0)
        label.Text = "  " .. text
        label.TextColor3 = Color3.fromRGB(200, 200, 200)
        label.Font = Enum.Font.SourceSans
        label.TextSize = 14
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = content
    end

    function Window:AddButton(text, callback)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 24)
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        btn.BorderColor3 = Color3.fromRGB(0, 0, 0)
        btn.Text = text
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.SourceSans
        btn.TextSize = 14
        btn.Parent = content

        btn.MouseButton1Click:Connect(function()
            if callback then
                callback()
            end
        end)
    end

    function Window:AddToggle(text, default, callback)
        local state = default or false

        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 24)
        btn.BackgroundColor3 = state and Color3.fromRGB(60, 120, 60) or Color3.fromRGB(40, 40, 40)
        btn.BorderColor3 = Color3.fromRGB(0, 0, 0)
        btn.Text = text .. " : " .. (state and "ON" or "OFF")
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.SourceSans
        btn.TextSize = 14
        btn.Parent = content

        btn.MouseButton1Click:Connect(function()
            state = not state
            btn.Text = text .. " : " .. (state and "ON" or "OFF")
            btn.BackgroundColor3 = state and Color3.fromRGB(60, 120, 60) or Color3.fromRGB(40, 40, 40)
            if callback then
                callback(state)
            end
        end)
    end

    return Window
end

return Library
