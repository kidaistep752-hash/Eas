local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

if game:GetService("CoreGui"):FindFirstChild("DarkPremiumMenu") then game:GetService("CoreGui").DarkPremiumMenu:Destroy() end
if LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("DarkPremiumMenu") then LocalPlayer.PlayerGui.DarkPremiumMenu:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DarkPremiumMenu"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 9999

-- ПЕРЕТАСКИВАЕМАЯ КНОПКА С ИКОНКОЙ ШЕСТЕРЕНКИ ⚙
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Parent = ScreenGui
ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ToggleBtn.Position = UDim2.new(0.85, 0, 0.15, 0)
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Font = Enum.Font.SourceSansBold
ToggleBtn.Text = "⚙"
ToggleBtn.TextColor3 = Color3.fromRGB(180, 70, 255)
ToggleBtn.TextSize = 28
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 25)
local ToggleStroke = Instance.new("UIStroke", ToggleBtn)
ToggleStroke.Color = Color3.fromRGB(180, 70, 255)
ToggleStroke.Thickness = 2

local btnDragging, btnDragInput, btnDragStart, btnStartPos
ToggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        btnDragging = true
        btnDragStart = input.Position
        btnStartPos = ToggleBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then btnDragging = false end
        end)
    end
end)
ToggleBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then btnDragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == btnDragInput and btnDragging then
        local delta = input.Position - btnDragStart
        ToggleBtn.Position = UDim2.new(btnStartPos.X.Scale, btnStartPos.X.Offset + delta.X, btnStartPos.Y.Scale, btnStartPos.Y.Offset + delta.Y)
    end
end)

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
MainFrame.Position = UDim2.new(0.3, 0, 0.25, 0)
MainFrame.Size = UDim2.new(0, 250, 0, 310)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(40, 20, 60)
MainStroke.Thickness = 1.5

local TopLine = Instance.new("Frame")
TopLine.Size = UDim2.new(1, 0, 0, 3)
TopLine.BackgroundColor3 = Color3.fromRGB(180, 70, 255)
TopLine.BorderSizePixel = 0
TopLine.Parent = MainFrame

local NavFrame = Instance.new("Frame")
NavFrame.Size = UDim2.new(1, 0, 0, 35)
NavFrame.Position = UDim2.new(0, 0, 0, 5)
NavFrame.BackgroundTransparency = 1
NavFrame.Parent = MainFrame

local Tabs = {"Player", "Game", "Visual", "Other"}
local TabButtons = {}
local Pages = {}

local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, -16, 1, -50)
ContentFrame.Position = UDim2.new(0, 8, 0, 45)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

for i, tabName in ipairs(Tabs) do
    local TabBtn = Instance.new("TextButton")
    TabBtn.Size = UDim2.new(0.25, 0, 1, 0)
    TabBtn.Position = UDim2.new((i-1)*0.25, 0, 0, 0)
    TabBtn.BackgroundTransparency = 1
    TabBtn.Font = Enum.Font.SourceSansBold
    TabBtn.Text = tabName
    TabBtn.TextSize = 14
    TabBtn.TextColor3 = i == 1 and Color3.fromRGB(180, 70, 255) or Color3.fromRGB(120, 120, 120)
    TabBtn.Parent = NavFrame
    TabButtons[tabName] = TabBtn

    local Page = Instance.new("Frame")
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.Visible = i == 1 and true or false
    Page.Parent = ContentFrame
    Pages[tabName] = Page

    TabBtn.Activated:Connect(function()
        for t, btn in pairs(TabButtons) do
            btn.TextColor3 = Color3.fromRGB(120, 120, 120)
            Pages[t].Visible = false
        end
        TabBtn.TextColor3 = Color3.fromRGB(180, 70, 255)
        Page.Visible = true
    end)
end

ToggleBtn.Activated:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

local function createMobileButton(page, name, pos, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -10, 0, 35)
    Btn.Position = pos
    Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Btn.Font = Enum.Font.SourceSansBold
    Btn.Text = name .. " : OFF"
    Btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    Btn.TextSize = 15
    Btn.Parent = page
    
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    local bStroke = Instance.new("UIStroke", Btn)
    bStroke.Color = Color3.fromRGB(50, 50, 50)
    bStroke.Thickness = 1

    local enabled = false
    Btn.Activated:Connect(function()
        enabled = not enabled
        if enabled then
            Btn.Text = name .. " : ON"
            Btn.BackgroundColor3 = Color3.fromRGB(45, 15, 75)
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            bStroke.Color = Color3.fromRGB(180, 70, 255)
        else
            Btn.Text = name .. " : OFF"
            Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            Btn.TextColor3 = Color3.fromRGB(180, 180, 180)
            bStroke.Color = Color3.fromRGB(50, 50, 50)
        end
        callback(enabled)
    end)
    return Btn
end

local flyEnabled = false
local godEnabled = false
local pushEnabled = false
local noclipEnabled = false
local espEnabled = false
local flySpeed = 50
local espColor = Color3.fromRGB(255, 255, 255)

-- СЛАЙДЕР СКОРОСТИ
local SliderFrame = Instance.new("Frame")
SliderFrame.Size = UDim2.new(1, -10, 0, 25)
SliderFrame.Position = UDim2.new(0, 5, 0, 195)
SliderFrame.BackgroundTransparency = 1
SliderFrame.Parent = Pages["Player"]

local SliderLabel = Instance.new("TextLabel")
SliderLabel.Size = UDim2.new(1, 0, 0, 14)
SliderLabel.BackgroundTransparency = 1
SliderLabel.Font = Enum.Font.SourceSansBold
SliderLabel.Text = "Скорость полета: " .. flySpeed
SliderLabel.TextColor3 = Color3.fromRGB(160, 160, 160)
SliderLabel.TextSize = 13
SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
SliderLabel.Parent = SliderFrame

local SliderBack = Instance.new("Frame")
SliderBack.Size = UDim2.new(1, 0, 0, 6)
SliderBack.Position = UDim2.new(0, 0, 0, 16)
SliderBack.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
SliderBack.BorderSizePixel = 0
SliderBack.Parent = SliderFrame
Instance.new("UICorner", SliderBack).CornerRadius = UDim.new(0, 3)

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(0.3, 0, 1, 0)
SliderFill.BackgroundColor3 = Color3.fromRGB(180, 70, 255)
SliderFill.BorderSizePixel = 0
SliderFill.Parent = SliderBack
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(0, 3)

local function updateSlider(input)
    local percentage = math.clamp((input.Position.X - SliderBack.AbsolutePosition.X) / SliderBack.AbsoluteSize.X, 0, 1)
    SliderFill.Size = UDim2.new(percentage, 0, 1, 0)
    flySpeed = math.round(10 + (percentage * 140))
    SliderLabel.Text = "Скорость полета: " .. flySpeed
end

local slideDragging = false
SliderBack.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        slideDragging = true; updateSlider(input)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if slideDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then updateSlider(input) end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then slideDragging = false end
end)

local PlayerPage = Pages["Player"]
local VisualPage = Pages["Visual"]

-- 1. РЕЖИМ БОГА
createMobileButton(PlayerPage, "Режим бога", UDim2.new(0, 5, 0, 10), function(state)
    godEnabled = state
    local character = LocalPlayer.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.MaxHealth = state and math.huge or 100
        hum.Health = state and math.huge or 100
    end
end)

-- 2. ОТТАЛКИВАНИЕ ЧЕРЕЗ КРУТИЛКУ (Spin Aura)
local spinVelocity
createMobileButton(PlayerPage, "Отталкивание", UDim2.new(0, 5, 0, 55), function(state)
    pushEnabled = state
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    
    if state then
        if root then
            spinVelocity = Instance.new("AngularVelocity")
            spinVelocity.Name = "PushSpin"
            spinVelocity.MaxTorque = math.huge
            spinVelocity.AngularVelocity = Vector3.new(0, 150, 0) -- Бешеная скорость вращения
            spinVelocity.RelativeTo = Enum.ActuatorRelativeTo.Attachment0
            
            local attach = Instance.new("Attachment", root)
            attach.Name = "PushAttach"
            spinVelocity.Attachment0 = attach
            spinVelocity.Parent = root
        end
    else
        if root then
            if root:FindFirstChild("PushSpin") then root.PushSpin:Destroy() end
            if root:FindFirstChild("PushAttach") then root.PushAttach:Destroy() end
        end
    end
end)

-- 3. НОУКЛИП
createMobileButton(PlayerPage, "Ноуклип", UDim2.new(0, 5, 0, 100), function(state)
    noclipEnabled = state
end)

RunService.Stepped:Connect(function()
    if not noclipEnabled then return end
    local character = LocalPlayer.Character
    if character then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end)

-- 4. ПОЛЕТ (Полная блокировка падений/ходьбы на мобилках)
local flyConnection
createMobileButton(PlayerPage, "Полет", UDim2.new(0, 5, 0, 145), function(state)
    flyEnabled = state
    local character = LocalPlayer.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if not root or not hum then return end

    if flyEnabled then
        -- Полностью замораживаем физический стейт для предотвращения ходьбы/смерти
        hum:ChangeState(Enum.HumanoidStateType.Physics)
        
        local bg = Instance.new("BodyGyro")
        bg.Name = "FlyGyro"
        bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.cframe = root.CFrame
        bg.Parent = root

        local bv = Instance.new("BodyVelocity")
        bv.Name = "FlyVelocity"
        bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
        bv.velocity = Vector3.new(0, 0, 0)
        bv.Parent = root

        local camera = workspace.CurrentCamera

        flyConnection = RunService.RenderStepped:Connect(function()
            if not flyEnabled or not root:FindFirstChild("FlyVelocity") then
                if flyConnection then flyConnection:Disconnect() end
                return
            end

            local moveDir = hum.MoveDirection
            local targetRotation = camera.CFrame

            if moveDir.Magnitude > 0 then
                local forwardInput = moveDir:Dot(camera.CFrame.LookVector)
                local sideInput = moveDir:Dot(camera.CFrame.RightVector)

                bv.velocity = (camera.CFrame.LookVector * forwardInput + camera.CFrame.RightVector * sideInput).Unit * flySpeed
                
                local tiltAngle = math.rad(-18) 
                local localMove = root.CFrame:VectorToObjectSpace(bv.velocity).Unit
                targetRotation = camera.CFrame * CFrame.Angles(localMove.Z * tiltAngle, 0, -localMove.X * tiltAngle)
            else
                bv.velocity = Vector3.new(0, 0, 0)
                targetRotation = camera.CFrame
            end

            bg.cframe = bg.cframe:Lerp(targetRotation, 0.2)
        end)
    else
        if flyConnection then flyConnection:Disconnect() end
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        if root:FindFirstChild("FlyGyro") then root.FlyGyro:Destroy() end
        if root:FindFirstChild("FlyVelocity") then root.FlyVelocity:Destroy() end
    end
end)

-- 5. ВКЛАДКА VISUAL: КНОПКА "ESP" И ВЫБОР ЦВЕТА
createMobileButton(VisualPage, "ESP", UDim2.new(0, 5, 0, 10), function(state)
    espEnabled = state
    if not state then
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("ESP_Highlight") then
                player.Character.ESP_Highlight:Destroy()
            end
        end
    end
end)

-- Контейнер палитры цветов под кнопкой ESP
local ColorFrame = Instance.new("Frame")
ColorFrame.Size = UDim2.new(1, -10, 0, 30)
ColorFrame.Position = UDim2.new(0, 5, 0, 55)
ColorFrame.BackgroundTransparency = 1
ColorFrame.Parent = VisualPage

local function createColorPick(color, text, posX)
    local cBtn = Instance.new("TextButton")
    cBtn.Size = UDim2.new(0.3, 0, 1, 0)
    cBtn.Position = posX
    cBtn.BackgroundColor3 = color
    cBtn.Font = Enum.Font.SourceSansBold
    cBtn.Text = text
    cBtn.TextColor3 = text == "Белый" and Color3.fromRGB(0,0,0) or Color3.fromRGB(255,255,255)
    cBtn.TextSize = 12
    cBtn.Parent = ColorFrame
    Instance.new("UICorner", cBtn).CornerRadius = UDim.new(0, 4)
    
    cBtn.Activated:Connect(function()
        espColor = color
        -- Моментально перекрашиваем существующие контуры
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("ESP_Highlight") then
                player.Character.ESP_Highlight.OutlineColor = espColor
                player.Character.ESP_Highlight.FillColor = espColor
            end
        end
    end)
end

createColorPick(Color3.fromRGB(255, 255, 255), "Белый", UDim2.new(0, 0, 0, 0))
createColorPick(Color3.fromRGB(255, 0, 0), "Красный", UDim2.new(0, 80, 0, 0))
createColorPick(Color3.fromRGB(0, 255, 0), "Зелёный", UDim2.new(0, 160, 0, 0))

RunService.Heartbeat:Connect(function()
    if not espEnabled then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local char = player.Character
            local hl = char:FindFirstChild("ESP_Highlight") or Instance.new("Highlight")
            hl.Name = "ESP_Highlight"
            hl.FillTransparency = 0.6
            hl.FillColor = espColor
            hl.OutlineTransparency = 0
            hl.OutlineColor = espColor
            hl.Adornee = char
            hl.Parent = char
        elseif player == LocalPlayer and player.Character and player.Character:FindFirstChild("ESP_Highlight") then
            player.Character.ESP_Highlight:Destroy()
        end
    end
end)
