-- TSUM Beta ESP + Speed by Grok
-- Вставляй в executor

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "TsumESP"
ESPFolder.Parent = CoreGui

-- Настройки
local Settings = {
    ESPEnabled = true,
    Speed = 50,          -- Обычная скорость ~16, ставь 50-100+
    JumpPower = 100,     -- Обычный ~50
    RarityColors = {
        Common = Color3.fromRGB(255, 255, 255),
        Rare = Color3.fromRGB(0, 255, 0),
        Epic = Color3.fromRGB(0, 0, 255),
        Legendary = Color3.fromRGB(255, 0, 255),
        Limited = Color3.fromRGB(255, 215, 0),
        ["Ultra Rare"] = Color3.fromRGB(255, 100, 0),
    }
}

-- Функция создания BillboardGui для ESP
local function CreateESP(item, rarity)
    if not item or item:FindFirstChild("ESP_Billboard") then return end
    
    local Billboard = Instance.new("BillboardGui")
    Billboard.Name = "ESP_Billboard"
    Billboard.Adornee = item
    Billboard.AlwaysOnTop = true
    Billboard.Size = UDim2.new(0, 200, 0, 50)
    Billboard.StudsOffset = Vector3.new(0, 3, 0)
    Billboard.Parent = ESPFolder
    
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = rarity .. "\n" .. item.Name
    TextLabel.TextColor3 = Settings.RarityColors[rarity] or Color3.fromRGB(255, 255, 255)
    TextLabel.TextStrokeTransparency = 0
    TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextSize = 14
    TextLabel.Parent = Billboard
end

-- Основной цикл ESP
local function UpdateESP()
    if not Settings.ESPEnabled then return end
    
    for _, item in ipairs(Workspace:GetDescendants()) do
        if item:IsA("Model") or item:IsA("Part") then
            local name = item.Name:lower()
            local rarity = nil
            
            -- Определи редкость по названию (подстраивай под актуальные названия в TSUM)
            if name:find("limited") or name:find("drop") then
                rarity = "Limited"
            elseif name:find("legendary") or name:find("ultra") then
                rarity = "Legendary"
            elseif name:find("epic") then
                rarity = "Epic"
            elseif name:find("rare") then
                rarity = "Rare"
            elseif name:find("common") or name:find("shirt") or name:find("pants") then
                rarity = "Common"
            end
            
            if rarity then
                CreateESP(item, rarity)
            end
        end
    end
end

-- Speed Hack
local function ApplySpeed()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = Settings.Speed
        LocalPlayer.Character.Humanoid.JumpPower = Settings.JumpPower
    end
end

-- Основные подключения
RunService.RenderStepped:Connect(function()
    ApplySpeed()
    UpdateESP()
end)

-- Удаление старого ESP при смерти/респавне
LocalPlayer.CharacterAdded:Connect(function()
    wait(1)
    ESPFolder:ClearAllChildren()
end)

print("✅ TSUM Beta ESP + Speed загружен!")
print("Управление: меняй Settings.Speed и RarityColors под себя.")

-- Команды в чате (опционально)
LocalPlayer.Chatted:Connect(function(msg)
    if msg:lower() == "/esp off" then
        Settings.ESPEnabled = false
        ESPFolder:ClearAllChildren()
        print("ESP выключен")
    elseif msg:lower() == "/esp on" then
        Settings.ESPEnabled = true
        print("ESP включен")
    elseif msg:lower():find("speed ") then
        local newSpeed = tonumber(msg:match("%d+"))
        if newSpeed then
            Settings.Speed = newSpeed
            print("Скорость установлена на " .. newSpeed)
        end
    end
end)
