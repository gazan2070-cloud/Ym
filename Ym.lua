-- ============================================
--  RYZEN SUPER CRASH v1.0 (SUPER EXPERT)
--  Для "99 ночей в лесу" (Grandma's Favourite Games)
--  НЕВИДИМЫЙ КУБ + ТЕЛЕПОРТ ВСЕХ ИГРОКОВ
-- ============================================

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "RyzenSuperCrash"
gui.Parent = player:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

-- ===== ГЛАВНОЕ МЕНЮ (НЕОНОВЫЙ ВИЗУАЛ) =====
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 450, 0, 350)
mainFrame.Position = UDim2.new(0.5, -225, 0.5, -175)
mainFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 20)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Parent = gui

-- НЕОНОВАЯ РАМКА (эффект свечения)
local glowFrame = Instance.new("Frame")
glowFrame.Size = UDim2.new(1, 10, 1, 10)
glowFrame.Position = UDim2.new(0, -5, 0, -5)
glowFrame.BackgroundColor3 = Color3.fromRGB(255, 0, 255)
glowFrame.BackgroundTransparency = 0.8
glowFrame.BorderSizePixel = 3
glowFrame.BorderColor3 = Color3.fromRGB(255, 0, 255)
glowFrame.Parent = mainFrame

-- ЗАГОЛОВОК
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "💀 SUPER CRASH v1.0"
title.TextColor3 = Color3.fromRGB(255, 0, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- КНОПКА КРАША (ГЛАВНАЯ)
local crashBtn = Instance.new("TextButton")
crashBtn.Size = UDim2.new(0.8, 0, 0, 60)
crashBtn.Position = UDim2.new(0.1, 0, 0.25, 0)
crashBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
crashBtn.BackgroundTransparency = 0.2
crashBtn.BorderSizePixel = 3
crashBtn.BorderColor3 = Color3.fromRGB(255, 100, 0)
crashBtn.Text = "🔥 АКТИВИРОВАТЬ КРАШ"
crashBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
crashBtn.TextScaled = true
crashBtn.Font = Enum.Font.GothamBold
crashBtn.Parent = mainFrame

-- СТАТУС
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 30)
status.Position = UDim2.new(0, 0, 0.5, 0)
status.BackgroundTransparency = 1
status.Text = "⚡ Готов к крашу"
status.TextColor3 = Color3.fromRGB(0, 255, 100)
status.TextScaled = true
status.Font = Enum.Font.Gotham
status.Parent = mainFrame

-- КНОПКА ЗАКРЫТИЯ
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 40, 0, 40)
closeBtn.Position = UDim2.new(1, -45, 0, 2)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
closeBtn.BackgroundTransparency = 0.2
closeBtn.BorderSizePixel = 2
closeBtn.BorderColor3 = Color3.fromRGB(255, 0, 0)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = mainFrame

local showBtn = Instance.new("TextButton")
showBtn.Size = UDim2.new(0, 70, 0, 50)
showBtn.Position = UDim2.new(1, -80, 0, 10)
showBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 255)
showBtn.BackgroundTransparency = 0.2
showBtn.BorderSizePixel = 3
showBtn.BorderColor3 = Color3.fromRGB(255, 0, 255)
showBtn.Text = "💀"
showBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
showBtn.TextScaled = true
showBtn.Font = Enum.Font.GothamBold
showBtn.Visible = false
showBtn.Parent = gui

closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    showBtn.Visible = true
end)

showBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = true
    showBtn.Visible = false
end)

-- ===== СУПЕР-ЭКСПЕРТНАЯ ФУНКЦИЯ КРАША =====
local function superCrash()
    status.Text = "⏳ Активация краша..."
    status.TextColor3 = Color3.fromRGB(255, 255, 0)
    task.wait(0.5)
    
    -- 1. СОЗДАЁМ ОГРОМНЫЙ ПРОЗРАЧНЫЙ КУБ В НЕБЕ
    local cube = Instance.new("Part")
    cube.Size = Vector3.new(500, 500, 500)
    cube.Position = Vector3.new(0, 1000, 0)
    cube.Anchored = true
    cube.CanCollide = true
    cube.Transparency = 0.9
    cube.BrickColor = BrickColor.new("Bright red")
    cube.Name = "CrashCube"
    cube.Parent = workspace
    
    -- Добавляем скрытый эффект (для нагрузки на сервер)
    for i = 1, 50 do
        local glow = Instance.new("Part")
        glow.Size = Vector3.new(10, 10, 10)
        glow.Position = cube.Position + Vector3.new(
            math.random(-200, 200),
            math.random(-200, 200),
            math.random(-200, 200)
        )
        glow.Anchored = true
        glow.CanCollide = false
        glow.Transparency = 0.8
        glow.BrickColor = BrickColor.new("Bright yellow")
        glow.Parent = workspace
        game:GetService("Debris"):AddItem(glow, 5)
    end
    
    -- 2. ТЕЛЕПОРТИРУЕМ ВСЕХ ИГРОКОВ В КУБ
    for _, target in pairs(game.Players:GetPlayers()) do
        if target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local root = target.Character.HumanoidRootPart
            pcall(function()
                root.CFrame = CFrame.new(cube.Position + Vector3.new(
                    math.random(-50, 50),
                    math.random(-50, 50),
                    math.random(-50, 50)
                ))
            end)
        end
    end
    
    status.Text = "✅ КРАШ АКТИВИРОВАН!"
    status.TextColor3 = Color3.fromRGB(255, 0, 0)
    
    -- 3. СОЗДАЁМ 500 ОБЪЕКТОВ ДЛЯ КРАША (переполнение физики)
    for i = 1, 500 do
        local part = Instance.new("Part")
        part.Size = Vector3.new(1, 1, 1)
        part.Position = cube.Position + Vector3.new(
            math.random(-200, 200),
            math.random(-200, 200),
            math.random(-200, 200)
        )
        part.Anchored = false
        part.CanCollide = true
        part.BrickColor = BrickColor.new("Bright red")
        part.Parent = workspace
        
        -- Добавляем скорость каждому объекту
        local velocity = Instance.new("BodyVelocity")
        velocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        velocity.Velocity = Vector3.new(
            math.random(-100, 100),
            math.random(-100, 100),
            math.random(-100, 100)
        )
        velocity.Parent = part
        
        game:GetService("Debris"):AddItem(part, 10)
    end
    
    -- 4. ДОПОЛНИТЕЛЬНАЯ НАГРУЗКА (спавн световых эффектов)
    for i = 1, 100 do
        local light = Instance.new("PointLight")
        light.Range = 100
        light.Brightness = 10
        light.Color = Color3.fromRGB(255, 0, 0)
        light.Parent = cube
    end
    
    -- 5. ПОПЫТКА КРАША ЧЕРЕЗ REMOTE (если есть)
    pcall(function()
        local remote = game:GetService("ReplicatedStorage"):FindFirstChild("CrashRemote")
        if remote then
            remote:FireServer()
        end
    end)
    
    -- 6. ФИНАЛЬНЫЙ ЭФФЕКТ (переполнение памяти)
    for i = 1, 1000 do
        local str = string.rep("A", 10000)
        _G[str] = str
    end
    
    print("💀 Супер-краш активирован!")
end

-- ===== НАЗНАЧЕНИЕ КНОПКИ =====
crashBtn.MouseButton1Click:Connect(function()
    superCrash()
end)

-- ПЕРЕТАСКИВАНИЕ МЕНЮ
local dragMain = false
mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragMain = true
    end
end)
mainFrame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragMain = false
    end
end)
mainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and dragMain then
        mainFrame.Position = UDim2.new(
            mainFrame.Position.X.Scale,
            mainFrame.Position.X.Offset + input.Delta.X,
            mainFrame.Position.Y.Scale,
            mainFrame.Position.Y.Offset + input.Delta.Y
        )
    end
end)

-- АНИМАЦИЯ НЕОНА (пульсация)
game:GetService("RunService").Heartbeat:Connect(function()
    local time = tick() % 2
    local alpha = math.abs(math.sin(time * math.pi))
    glowFrame.BackgroundTransparency = 0.5 + alpha * 0.4
    glowFrame.BorderColor3 = Color3.fromRGB(255 * alpha, 0, 255 * (1 - alpha))
end)

print("💀 Ryzen Super Crash загружен!")
print("🔥 Нажми 'АКТИВИРОВАТЬ КРАШ' для уничтожения сервера.")
