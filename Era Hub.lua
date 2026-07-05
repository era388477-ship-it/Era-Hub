-- Проверяем, загружена ли игра, чтобы избежать ошибок
if not game:IsLoaded() then
    game.Loaded:Wait()
end

-- Подключение библиотеки интерфейса Orion Lib
local OrionLib = loadstring(game:HttpGet(('https://githubusercontent.com')))()

-- Создание главного окна скрипта
local Window = OrionLib:MakeWindow({
    Name = "Era Hub | Animal Hospital", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "EraHubAnimalHospital"
})

-- Переменные для хранения состояния функций (автоферма)
local autoTreat = false
local autoClean = false

-- Функция для автоматического лечения животных (пример логики взаимодействия)
task.spawn(function()
    while task.wait(1) do
        if autoTreat then
            -- Скрипт ищет инструменты лечения или триггеры в рабочей области игры
            -- ВНИМАНИЕ: Пути к объектам могут отличаться в зависимости от текущего обновления игры
            pcall(function()
                local player = game.Players.LocalPlayer
                local character = player.Character or player.CharacterAdded:Wait()
                
                -- Логика: находим больное животное и симулируем клик/взаимодействие
                for _, animal in ipairs(workspace:GetChildren()) do
                    if animal:FindFirstChild("NeedsHelp") and animal.NeedsHelp.Value == true then
                        -- Телепортация к животному для лечения
                        character.HumanoidRootPart.CFrame = animal.PrimaryPart.CFrame + Vector3.new(0, 3, 0)
                        task.wait(0.5)
                        -- Симуляция клика по кнопке лечения
                        if animal:FindFirstChild("ClickDetector") then
                            fireclickdetector(animal.ClickDetector)
                        end
                        break
                    end
                end
            end)
        end
    end
end)

-- Вкладка "Главная" (Main)
local MainTab = Window:MakeTab({
    Name = "Главная",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- Раздел с автоматическими функциями
MainTab:AddSection({
    Name = "Автоматизация (AutoFarm)"
})

MainTab:AddToggle({
    Name = "Авто-лечение животных",
    Default = false,
    Callback = function(Value)
        autoTreat = Value
        if Value then
            OrionLib:MakeNotification({
                Name = "Era Hub",
                Content = "Авто-лечение успешно активировано!",
                Image = "rbxassetid://4483345998",
                Time = 3
            })
        end
    end    
})

-- Вкладка "Персонаж" (Player)
local PlayerTab = Window:MakeTab({
    Name = "Игрок",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

PlayerTab:AddSection({
    Name = "Настройки персонажа"
})

-- Ползунок скорости бега
PlayerTab:AddSlider({
    Name = "Скорость бега (WalkSpeed)",
    Min = 16,
    Max = 150,
    Default = 16,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "спидхак",
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end    
})

-- Ползунок высоты прыжка
PlayerTab:AddSlider({
    Name = "Высота прыжка (JumpPower)",
    Min = 50,
    Max = 300,
    Default = 50,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "прыжок",
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
    end    
})

-- Инициализация интерфейса
OrionLib:Init()
