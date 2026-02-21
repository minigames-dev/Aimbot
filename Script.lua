--================================--
--        DESTROYED STUDIO         --
-- AIMBOT + FOV (GUI) + ESP        --
--        MOBILE VERSION   v2      --
--================================--

-- SERVICES
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

--================================--
--             CONFIG             --
--================================--

local Config = {
    Aimbot = false,
    ESP = false,
    FOV_Ativo = false,
    FOV = 120,          -- valor inicial um pouco maior
    Suavidade = 5,
    ParteAlvo = "Head"  -- "Head" ou "HumanoidRootPart"
}

local function SmoothValue()
    return math.clamp(Config.Suavidade / 10, 0.05, 1)
end

-- Cores (tema vermelho)
local COLOR_MAIN   = Color3.fromRGB(220, 40, 40)
local COLOR_DARK   = Color3.fromRGB(30, 30, 35)
local COLOR_ACCENT = Color3.fromRGB(255, 70, 70)
local COLOR_TEXT   = Color3.fromRGB(245, 245, 255)

--================================--
--              GUI               --
--==================================

local Gui = Instance.new("ScreenGui")
Gui.Name = "DestroyedStudio"
Gui.ResetOnSpawn = false
Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Frame principal (GUI normal)
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 260, 0, 240)
Main.Position = UDim2.new(0.5, -130, 0.5, -120)
Main.BackgroundColor3 = COLOR_DARK
Main.Active = true
Main.Draggable = true
Main.BorderSizePixel = 0
Main.Visible = true
Main.Parent = Gui

local UICorner = Instance.new("UICorner", Main)
UICorner.CornerRadius = UDim.new(0, 14)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = COLOR_ACCENT
Stroke.Thickness = 2.2
Stroke.Transparency = 0.1

-- Título + Botão X
local TitleBar = Instance.new("Frame", Main)
TitleBar.Size = UDim2.new(1, 0, 0, 34)
TitleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
TitleBar.BorderSizePixel = 0

local Title = Instance.new("TextLabel", TitleBar)
Title.Size = UDim2.new(0.8, 0, 1, 0)
Title.Position = UDim2.new(0.05, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "DESTROYED STUDIO"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 16
Title.TextColor3 = COLOR_ACCENT
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseButton = Instance.new("TextButton", TitleBar)
CloseButton.Size = UDim2.new(0, 28, 0, 28)
CloseButton.Position = UDim2.new(1, -34, 0.5, -14)
CloseButton.BackgroundColor3 = Color3.fromRGB(190, 30, 30)
CloseButton.Text = "X"
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 18
CloseButton.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", CloseButton).CornerRadius = UDim.new(0,6)

-- Bola minimizada (vermelha)
local Ball = Instance.new("Frame")
Ball.Size = UDim2.new(0, 64, 0, 64)
Ball.Position = UDim2.new(0.08, 0, 0.85, -32)
Ball.BackgroundColor3 = Color3.fromRGB(220, 30, 30)
Ball.BorderSizePixel = 0
Ball.Visible = false
Ball.Parent = Gui

local BallCorner = Instance.new("UICorner", Ball)
BallCorner.CornerRadius = UDim.new(1, 0)

local BallStroke = Instance.new("UIStroke", Ball)
BallStroke.Color = Color3.fromRGB(255, 90, 90)
BallStroke.Thickness = 3

local BallLabel = Instance.new("TextLabel", Ball)
BallLabel.Size = UDim2.new(1,0,1,0)
BallLabel.BackgroundTransparency = 1
BallLabel.Text = "DS"
BallLabel.Font = Enum.Font.GothamBlack
BallLabel.TextSize = 24
BallLabel.TextColor3 = Color3.new(1,1,1)

-- ScrollingFrame
local Scroll = Instance.new("ScrollingFrame", Main)
Scroll.Position = UDim2.new(0, 0, 0, 38)
Scroll.Size = UDim2.new(1, 0, 1, -42)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 380)  -- aumentado um pouco para caber o novo botão
Scroll.ScrollBarImageColor3 = COLOR_ACCENT
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0

--==================================
--          UI HELPERS            --
--==================================

local function CriarToggle(texto, yPos, callback)
    local state = false
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.92, 0, 0, 32)
    btn.Position = UDim2.new(0.04, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 58)
    btn.Text = texto .. " : OFF"
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.TextColor3 = COLOR_TEXT
    btn.Parent = Scroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()  
        state = not state  
        btn.Text = texto .. " : " .. (state and "ON" or "OFF")  
        btn.BackgroundColor3 = state and COLOR_ACCENT or Color3.fromRGB(50,50,58)  
        callback(state)  
    end)
end

local function CriarBotao(texto, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.92, 0, 0, 30)
    btn.Position = UDim2.new(0.04, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(70, 20, 20)
    btn.Text = texto
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Parent = Scroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(callback)
end

--==================================
--             BOTÕES             --
--==================================

CriarToggle("AIMBOT",          10,  function(v) Config.Aimbot    = v end)
CriarToggle("ATIVAR FOV",      50,  function(v) Config.FOV_Ativo = v end)
CriarToggle("ESP VERMELHO",    90,  function(v) Config.ESP       = v end)

-- Suavidade
local SuavLabel = Instance.new("TextLabel", Scroll)
SuavLabel.Position = UDim2.new(0.04, 0, 0, 130)
SuavLabel.Size     = UDim2.new(0.92, 0, 0, 20)
SuavLabel.BackgroundTransparency = 1
SuavLabel.Text     = "Suavidade: 5"
SuavLabel.Font     = Enum.Font.Gotham
SuavLabel.TextSize = 13
SuavLabel.TextColor3 = Color3.fromRGB(220, 180, 180)

CriarBotao("Suavidade +",  155, function()
    Config.Suavidade = math.clamp(Config.Suavidade + 1, 1, 12)
    SuavLabel.Text = "Suavidade: " .. Config.Suavidade
end)

CriarBotao("Suavidade -",  190, function()
    Config.Suavidade = math.clamp(Config.Suavidade - 1, 1, 12)
    SuavLabel.Text = "Suavidade: " .. Config.Suavidade
end)

-- FOV controles
CriarBotao("FOV +10",  230, function() Config.FOV = Config.FOV + 10 end)
CriarBotao("FOV -10",  265, function() Config.FOV = math.max(30, Config.FOV - 10) end)

-- Novo: Alternar parte do corpo
local ParteLabel = Instance.new("TextLabel", Scroll)
ParteLabel.Position = UDim2.new(0.04, 0, 0, 300)
ParteLabel.Size     = UDim2.new(0.92, 0, 0, 20)
ParteLabel.BackgroundTransparency = 1
ParteLabel.Text     = "Mirando: Cabeça"
ParteLabel.Font     = Enum.Font.Gotham
ParteLabel.TextSize = 13
ParteLabel.TextColor3 = Color3.fromRGB(220, 180, 180)

CriarBotao("Alternar Parte (Cabeça/Barriga)", 325, function()
    if Config.ParteAlvo == "Head" then
        Config.ParteAlvo = "HumanoidRootPart"
        ParteLabel.Text = "Mirando: Barriga"
    else
        Config.ParteAlvo = "Head"
        ParteLabel.Text = "Mirando: Cabeça"
    end
end)

--==================================
--        FOV CIRCLE (MOBILE)     --
--==================================

local FOVCircle = Instance.new("Frame", Gui)
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Position    = UDim2.new(0.5, 0, 0.5, 0)
FOVCircle.BackgroundColor3 = COLOR_ACCENT
FOVCircle.BackgroundTransparency = 0.82
FOVCircle.BorderSizePixel = 0
FOVCircle.Visible = false
Instance.new("UICorner", FOVCircle).CornerRadius = UDim.new(1, 0)

local FOVStroke = Instance.new("UIStroke", FOVCircle)
FOVStroke.Color = COLOR_MAIN
FOVStroke.Thickness = 2.5

--==================================
--     FECHAR / MINIMIZAR LÓGICA  --
--==================================

CloseButton.MouseButton1Click:Connect(function()
    Main.Visible = false
    Ball.Visible = true
end)

Ball.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        Main.Visible = true
        Ball.Visible = false
    end
end)

--==================================
--          ESP (vermelho)        --
--==================================

local ESPPlayers = {}

local function LimparESP(player)
    if ESPPlayers[player] then
        for _, drawing in pairs(ESPPlayers[player]) do
            drawing:Remove()
        end
        ESPPlayers[player] = nil
    end
end

local function CriarESP(player)
    if player == LocalPlayer then return end
    LimparESP(player)

    local line = Drawing.new("Line")  
    local name = Drawing.new("Text")  

    ESPPlayers[player] = {line, name}  

    local connection  
    connection = RunService.RenderStepped:Connect(function()  
        if not Config.ESP or not player or not player.Parent then  
            connection:Disconnect()  
            LimparESP(player)  
            return  
        end  

        if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then  
            line.Visible = false  
            name.Visible = false  
            return  
        end  

        local root = player.Character.HumanoidRootPart  
        local pos, onScreen = Camera:WorldToViewportPoint(root.Position + Vector3.new(0, 3, 0))  

        if onScreen then  
            line.Visible = true  
            line.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)  
            line.To = Vector2.new(pos.X, pos.Y)  
            line.Color = COLOR_ACCENT  
            line.Thickness = 1.4  

            name.Visible = true  
            name.Text = player.Name  
            name.Position = Vector2.new(pos.X, pos.Y - 24)  
            name.Size = 14  
            name.Center = true  
            name.Outline = true  
            name.Color = COLOR_ACCENT  
        else  
            line.Visible = false  
            name.Visible = false  
        end  
    end)
end

for _, p in pairs(Players:GetPlayers()) do CriarESP(p) end
Players.PlayerAdded:Connect(CriarESP)
Players.PlayerRemoving:Connect(LimparESP)

--==================================
--        LOOP PRINCIPAL          --
--==================================

RunService.RenderStepped:Connect(function()
    -- FOV circle
    FOVCircle.Visible = Config.FOV_Ativo
    if Config.FOV_Ativo then
        local size = UDim2.new(0, Config.FOV * 2, 0, Config.FOV * 2)
        FOVCircle.Size = size
    end

    -- Aimbot  
    if Config.Aimbot then  
        local target, closest = nil, Config.FOV  
        local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)  

        for _, p in pairs(Players:GetPlayers()) do  
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild(Config.ParteAlvo) then  
                local parte = p.Character[Config.ParteAlvo]  
                local screenPos, visible = Camera:WorldToViewportPoint(parte.Position)  
                if visible then  
                    local distance = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude  
                    if distance < closest then  
                        closest = distance  
                        target = parte  
                    end  
                end  
            end  
        end  

        if target then  
            local targetCFrame = CFrame.new(Camera.CFrame.Position, target.Position)  
            Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, SmoothValue())  
        end  
    end
end)

print("Destroyed Studio MOBILE v2 carregado - com escolha de cabeça ou barriga")
