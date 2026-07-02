

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Hile Durumları
local Toggles = {
    Hitbox = false,
    Speed = false,
    SilentAim = false,
    ESP = false
}

local Config = {
    HitboxSize = 10,
    WalkSpeedValue = 50,
    CorrectKey = "synder451"
}



local CoreGui = game:GetService("CoreGui")

if CoreGui:FindFirstChild("CustomCheatMenu") then
    CoreGui.CustomCheatMenu:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CustomCheatMenu"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

local KeyFrame = Instance.new("Frame")
KeyFrame.Name = "KeyFrame"
KeyFrame.Size = UDim2.new(0, 320, 0, 200)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -100)
KeyFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
KeyFrame.BorderSizePixel = 0
KeyFrame.Active = true
KeyFrame.Draggable = true
KeyFrame.Parent = ScreenGui

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 10)
KeyCorner.Parent = KeyFrame

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
KeyTitle.Text = "  SYNDERHUB KEY SYSTEM"
KeyTitle.TextColor3 = Color3.fromRGB(0, 170, 255)
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextSize = 14
KeyTitle.TextXAlignment = Enum.TextXAlignment.Left
KeyTitle.Parent = KeyFrame

local KeyTitleCorner = Instance.new("UICorner")
KeyTitleCorner.CornerRadius = UDim.new(0, 10)
KeyTitleCorner.Parent = KeyTitle

local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(0, 260, 0, 40)
TextBox.Position = UDim2.new(0.5, -130, 0.45, -20)
TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
TextBox.Text = ""
TextBox.PlaceholderText = "Key Giriniz..."
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.Font = Enum.Font.Gotham
TextBox.TextSize = 14
TextBox.Parent = KeyFrame

local TextCorner = Instance.new("UICorner")
TextCorner.CornerRadius = UDim.new(0, 6)
TextCorner.Parent = TextBox

local SubmitBtn = Instance.new("TextButton")
SubmitBtn.Size = UDim2.new(0, 260, 0, 40)
SubmitBtn.Position = UDim2.new(0.5, -130, 0.75, -20)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
SubmitBtn.Text = "Kontrol Et"
SubmitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SubmitBtn.Font = Enum.Font.GothamBold
SubmitBtn.TextSize = 14
SubmitBtn.Parent = KeyFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = SubmitBtn


local IntroFrame = Instance.new("Frame")
IntroFrame.Name = "IntroFrame"
IntroFrame.Size = UDim2.new(0, 400, 0, 100)
IntroFrame.Position = UDim2.new(0.5, -200, 0.5, -50)
IntroFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
IntroFrame.BackgroundTransparency = 1
IntroFrame.BorderSizePixel = 0
IntroFrame.Visible = false
IntroFrame.Parent = ScreenGui

local IntroCorner = Instance.new("UICorner")
IntroCorner.CornerRadius = UDim.new(0, 12)
IntroCorner.Parent = IntroFrame

local IntroLabel = Instance.new("TextLabel")
IntroLabel.Size = UDim2.new(1, 0, 1, 0)
IntroLabel.BackgroundTransparency = 1
IntroLabel.Text = "Welcome to SynderHub"
IntroLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
IntroLabel.Font = Enum.Font.GothamBold
IntroLabel.TextSize = 28
IntroLabel.TextTransparency = 1
IntroLabel.Parent = IntroFrame


local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 450, 0, 320)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

-- Yan Menü (Sol Panel - Sekmeler için)
local SidePanel = Instance.new("Frame")
SidePanel.Name = "SidePanel"
SidePanel.Size = UDim2.new(0, 130, 1, 0)
SidePanel.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
SidePanel.BorderSizePixel = 0
SidePanel.Parent = MainFrame

local SideCorner = Instance.new("UICorner")
SideCorner.CornerRadius = UDim.new(0, 10)
SideCorner.Parent = SidePanel

local HubTitle = Instance.new("TextLabel")
HubTitle.Size = UDim2.new(1, 0, 0, 40)
HubTitle.BackgroundTransparency = 1
HubTitle.Text = "SynderHub"
HubTitle.TextColor3 = Color3.fromRGB(0, 170, 255)
HubTitle.Font = Enum.Font.GothamBold
HubTitle.TextSize = 16
HubTitle.Parent = SidePanel

local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, 0, 1, -40)
TabContainer.Position = UDim2.new(0, 0, 0, 40)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = SidePanel

local TabListLayout = Instance.new("UIListLayout")
TabListLayout.Parent = TabContainer
TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabListLayout.Padding = UDim.new(0, 6)

-- İçerik Alanı (Sağ Panel)
local ContentContainer = Instance.new("Frame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Size = UDim2.new(1, -140, 1, -20)
ContentContainer.Position = UDim2.new(0, 140, 0, 10)
ContentContainer.BackgroundTransparency = 1
ContentContainer.Parent = MainFrame


local Tabs = {}
local FirstTab = nil

local function CreateTab(tabName, layoutOrder)
    -- Sekme Butonu
    local TabBtn = Instance.new("TextButton")
    TabBtn.Size = UDim2.new(0, 110, 0, 35)
    TabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    TabBtn.Text = tabName
    TabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabBtn.Font = Enum.Font.GothamSemibold
    TabBtn.TextSize = 13
    TabBtn.LayoutOrder = layoutOrder
    TabBtn.Parent = TabContainer
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = TabBtn
    
    TabBtn.AnchorPoint = Vector2.new(0, 0)
    TabBtn.Position = UDim2.new(0, 10, 0, 0)

    -- Sekme İçerik Sayfası
    local TabPage = Instance.new("ScrollingFrame")
    TabPage.Size = UDim2.new(1, 0, 1, 0)
    TabPage.BackgroundTransparency = 1
    TabPage.CanvasSize = UDim2.new(0, 0, 0, 0)
    TabPage.ScrollBarThickness = 2
    TabPage.Visible = false
    TabPage.Parent = ContentContainer

    local PageLayout = Instance.new("UIListLayout")
    PageLayout.Parent = TabPage
    PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    PageLayout.Padding = UDim.new(0, 8)

    Tabs[tabName] = {Button = TabBtn, Page = TabPage}

    TabBtn.MouseButton1Click:Connect(function()
        for _, t in pairs(Tabs) do
            t.Page.Visible = false
            t.Button.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
            t.Button.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        TabPage.Visible = true
        TabBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)

    if not FirstTab then
        FirstTab = tabName
    end
    
    return TabPage
end

-- Sayfaları Oluştur
local MainTab = CreateTab("Hileler", 1)
local DiscordTab = CreateTab("Discord", 2)
local CreatorsTab = CreateTab("Yapımcılar", 3)

local function InitTabs()
    if FirstTab and Tabs[FirstTab] then
        Tabs[FirstTab].Page.Visible = true
        Tabs[FirstTab].Button.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
        Tabs[FirstTab].Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end



local function CreateToggleButton(parent, name, text, layoutOrder, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 40)
    Button.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    Button.Text = text .. " : KAPALI"
    Button.TextColor3 = Color3.fromRGB(200, 50, 50)
    Button.Font = Enum.Font.GothamSemibold
    Button.TextSize = 13
    Button.LayoutOrder = layoutOrder
    Button.Parent = parent
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = Button

    Button.MouseButton1Click:Connect(function()
        Toggles[name] = not Toggles[name]
        if Toggles[name] then
            Button.Text = text .. " : AÇIK"
            Button.TextColor3 = Color3.fromRGB(50, 200, 50)
            Button.BackgroundColor3 = Color3.fromRGB(45, 55, 45)
        else
            Button.Text = text .. " : KAPALI"
            Button.TextColor3 = Color3.fromRGB(200, 50, 50)
            Button.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        end
        callback(Toggles[name])
    end)
end

local function CreateInfoLabel(parent, text, color, layoutOrder)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -10, 0, 45)
    Label.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
    Label.Text = text
    Label.TextColor3 = color or Color3.fromRGB(230, 230, 230)
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 13
    Label.LayoutOrder = layoutOrder
    Label.Parent = parent

    local lblCorner = Instance.new("UICorner")
    lblCorner.CornerRadius = UDim.new(0, 6)
    lblCorner.Parent = Label
end

local function CreateCopyButton(parent, text, link, layoutOrder)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 40)
    Button.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 13
    Button.LayoutOrder = layoutOrder
    Button.Parent = parent
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = Button

    Button.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(link)
            Button.Text = "Link Kopyalandı!"
            task.wait(2)
            Button.Text = text
        else
            Button.Text = "Executor desteklemiyor!"
            task.wait(2)
            Button.Text = text
        end
    end)
end



-- 1. Hileler Sekmesi
CreateToggleButton(MainTab, "Hitbox", "Büyük Hitbox", 1, function(state)
    if not state then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                player.Character.HumanoidRootPart.Transparency = 1
            end
        end
    end
end)
CreateToggleButton(MainTab, "Speed", "Hız Hilesi (SpeedHack)", 2, function(state)
    if not state and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 16
    end
end)
CreateToggleButton(MainTab, "SilentAim", "Sessiz Aimbot (Silent Aim)", 3, function(state) end)
CreateToggleButton(MainTab, "ESP", "Oyuncu Gösterici (ESP)", 4, function(state) end)

-- 2. Discord Sekmesi
CreateInfoLabel(DiscordTab, "Topluluğumuza katılmak ve güncellemeleri\ntakip etmek için discord adresimiz:", Color3.fromRGB(200, 200, 200), 1)
CreateCopyButton(DiscordTab, "Discord Davetini Kopyala", "https://discord.gg/synder", 2)
CreateInfoLabel(DiscordTab, "Link: https://discord.gg/synder", Color3.fromRGB(0, 170, 255), 3)

-- 3. Creators Sekmesi
CreateInfoLabel(CreatorsTab, "👑 Main Developer: Diwonas", Color3.fromRGB(255, 215, 0), 1)
CreateInfoLabel(CreatorsTab, "🛠️ Co-Developer: Kaos", Color3.fromRGB(200, 200, 200), 2)

local function RunIntroAnimation()
    IntroFrame.Visible = true
    local tweenInfo = TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    
    TweenService:Create(IntroFrame, tweenInfo, {BackgroundTransparency = 0.2}):Play()
    TweenService:Create(IntroLabel, tweenInfo, {TextTransparency = 0}):Play()
    task.wait(2.2)
    
    local fadeOutInfo = TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    TweenService:Create(IntroFrame, fadeOutInfo, {BackgroundTransparency = 1}):Play()
    TweenService:Create(IntroLabel, fadeOutInfo, {TextTransparency = 1}):Play()
    task.wait(0.6)
    
    IntroFrame:Destroy()
    InitTabs()
    MainFrame.Visible = true
end

SubmitBtn.MouseButton1Click:Connect(function()
    if TextBox.Text == Config.CorrectKey then
        SubmitBtn.Text = "Giriş Başarılı!"
        SubmitBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        task.wait(1)
        KeyFrame:Destroy()
        RunIntroAnimation()
    else
        SubmitBtn.Text = "Hatalı Key!"
        SubmitBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        task.wait(1.5)
        SubmitBtn.Text = "Kontrol Et"
        SubmitBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    end
end)



-- 1. Hitbox Extender
task.spawn(function()
    while task.wait(0.5) do
        if not Toggles.Hitbox then continue end
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local hrp = player.Character.HumanoidRootPart
                hrp.Size = Vector3.new(Config.HitboxSize, Config.HitboxSize, Config.HitboxSize)
                hrp.Transparency = 0.7
                hrp.BrickColor = BrickColor.new("Really blue")
                hrp.Material = Enum.Material.Neon
                hrp.CanCollide = false
            end
        end
    end
end)

-- 2. Speed Hack
RunService.RenderStepped:Connect(function()
    if Toggles.Speed and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = Config.WalkSpeedValue
    end
end)

-- 3. Silent Aim
local function GetClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local pos, onScreen = Camera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
            if onScreen then
                local magnitude = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)).Magnitude
                if magnitude < shortestDistance then
                    closestPlayer = player
                    shortestDistance = magnitude
                end
            end
        end
    end
    return closestPlayer
end

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    if Toggles.SilentAim and (method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRay" or method == "Raycast") then
        local target = GetClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            local origin = args[1].Origin
            local direction = (target.Character.Head.Position - origin).Unit * 1000
            if method == "Raycast" then
                args[2] = direction
            else
                args[1] = Ray.new(origin, direction)
            end
            return oldNamecall(self, unpack(args))
        end
    end
    return oldNamecall(self, ...)
end)

-- 4. ESP
local function CreateESP(player)
    local Box = Instance.new("BoxHandleAdornment")
    Box.Name = "ESPBox"
    Box.AlwaysOnTop = true
    Box.ZIndex = 5
    Box.Color3 = Color3.fromRGB(0, 170, 255)
    Box.Size = Vector3.new(4, 6, 4)
    Box.Transparency = 0.6
    Box.Parent = ScreenGui

    local Billboard = Instance.new("BillboardGui")
    Billboard.Name = "ESPName"
    Billboard.AlwaysOnTop = true
    Billboard.Size = UDim2.new(0, 200, 0, 50)
    Billboard.StudsOffset = Vector3.new(0, 4, 0)
    
    local NameLabel = Instance.new("TextLabel")
    NameLabel.Size = UDim2.new(1, 0, 1, 0)
    NameLabel.BackgroundTransparency = 1
    NameLabel.Text = player.Name
    NameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    NameLabel.Font = Enum.Font.GothamBold
    NameLabel.TextSize = 12
    NameLabel.Parent = Billboard
    Billboard.Parent = ScreenGui

    local updater
    updater = RunService.RenderStepped:Connect(function()
        if Toggles.ESP and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            Box.Adornee = player.Character.HumanoidRootPart
            Billboard.Adornee = player.Character.HumanoidRootPart
            Box.Visible = true
            Billboard.Enabled = true
        else
            Box.Visible = false
            Billboard.Enabled = false
        end
    end)

    player.AncestryChanged:Connect(function()
        if not player:IsDescendantOf(Players) then
            Box:Destroy()
            Billboard:Destroy()
            updater:Disconnect()
        end
    end)
end

for _, p in ipairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then CreateESP(p) end
end
Players.PlayerAdded:Connect(function(p)
    if p ~= LocalPlayer then CreateESP(p) end
end)

-- Kısayol Tuşu Mekanizması (Sağ Ctrl)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.RightControl and not ScreenGui:FindFirstChild("KeyFrame") and not ScreenGui:FindFirstChild("IntroFrame") then
        MainFrame.Visible = not MainFrame.Visible
    end
end)