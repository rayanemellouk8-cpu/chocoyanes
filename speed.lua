local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- Configuración de velocidades (Límite aumentado)
local NORMAL_SPEED = 16 -- Velocidad normal del juego por defecto
local stealSpeedBonus = 50 -- Velocidad extra inicial al robar
local isStealingSpeedActive = false

-- Función para verificar si estás cargando/robando un Brainrot
local function checkIsStealing(character)
    for _, item in pairs(character:GetChildren()) do
        if item:IsA("Tool") and (string.lower(item.Name):find("brainrot") or string.lower(item.Name):find("steal") or string.lower(item.Name):find("cash") or string.lower(item.Name):find("item")) then
            return true
        end
    end
    return false
end

-- Interfaz gráfica optimizada para Delta (Móvil)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "StealBrainrotSpeedGui"
screenGui.Parent = CoreGui
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 110)
frame.Position = UDim2.new(0, 10, 0, 120)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BackgroundTransparency = 0.1
frame.BorderSizePixel = 0
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(150, 50, 255)
stroke.Thickness = 1
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
title.Text = "Brainrot Speed Menu"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 13
title.Font = Enum.Font.GothamBold
title.BorderSizePixel = 0
title.Parent = frame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = title

-- Texto principal: Speed al robar
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.9, 0, 0, 25)
speedLabel.Position = UDim2.new(0.05, 0, 0, 35)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed al robar: " .. tostring(stealSpeedBonus)
speedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
speedLabel.TextSize = 12
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = frame

-- Botón Menos (-)
local minusButton = Instance.new("TextButton")
minusButton.Size = UDim2.new(0.4, 0, 0, 30)
minusButton.Position = UDim2.new(0.05, 0, 0, 68)
minusButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
minusButton.Text = "-"
minusButton.TextColor3 = Color3.fromRGB(255, 255, 255)
minusButton.TextSize = 18
minusButton.Font = Enum.Font.GothamBold
minusButton.Parent = frame

local minusCorner = Instance.new("UICorner")
minusCorner.CornerRadius = UDim.new(0, 6)
minusCorner.Parent = minusButton

-- Botón Más (+)
local plusButton = Instance.new("TextButton")
plusButton.Size = UDim2.new(0.4, 0, 0, 30)
plusButton.Position = UDim2.new(0.55, 0, 0, 68)
plusButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
plusButton.Text = "+"
plusButton.TextColor3 = Color3.fromRGB(255, 255, 255)
plusButton.TextSize = 18
plusButton.Font = Enum.Font.GothamBold
plusButton.Parent = frame

local plusCorner = Instance.new("UICorner")
plusCorner.CornerRadius = UDim.new(0, 6)
plusCorner.Parent = plusButton

-- Control de botones + y - (Sube de 15 en 15 hasta un máximo de 300)
plusButton.MouseButton1Click:Connect(function()
    stealSpeedBonus = stealSpeedBonus + 15
    if stealSpeedBonus > 300 then stealSpeedBonus = 300 end
    speedLabel.Text = "Speed al robar: " .. tostring(stealSpeedBonus)
end)

minusButton.MouseButton1Click:Connect(function()
    stealSpeedBonus = stealSpeedBonus - 15
    if stealSpeedBonus < 10 then stealSpeedBonus = 10 end
    speedLabel.Text = "Speed al robar: " .. tostring(stealSpeedBonus)
end)

-- Sistema de arrastre para Delta (Móvil)
local dragging, dragStart, startPos
frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Bucle principal que controla la velocidad de forma inteligente
task.spawn(function()
    while task.wait(0.1) do
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                if checkIsStealing(char) then
                    humanoid.WalkSpeed = stealSpeedBonus
                else
                    humanoid.WalkSpeed = NORMAL_SPEED
                end
            end
        end
    end
end)

print("[Steal a Brainrot] High Speed Script Carregado Correctamente!")
