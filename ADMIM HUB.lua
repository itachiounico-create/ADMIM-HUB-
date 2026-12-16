
--========================================================
--                    ADMIM HUB V3
--              MENU COMPLETO + CONFIGURAÇÕES
--========================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--========================================================
-- CONFIGURAÇÕES PADRÃO
--========================================================

local MENU_IMAGE = "rbxassetid://9668855945"
local OPEN_IMAGE = "rbxassetid://15934136165"

local MENU_WIDTH = 400
local MENU_HEIGHT = 350

local PANEL_TRANSPARENCY = 0.48
local SIDEBAR_TRANSPARENCY = 0.48
local OVERLAY_TRANSPARENCY = 0.55

local WHITE = Color3.fromRGB(245,245,245)
local GRAY = Color3.fromRGB(155,155,160)
local DARK = Color3.fromRGB(15,15,18)
local LINE = Color3.fromRGB(75,75,80)
local RED = Color3.fromRGB(135,38,43)

--========================================================
-- INTERFACE PRINCIPAL
--========================================================

local GUI = Instance.new("ScreenGui")
GUI.Name = "ADMIM_HUB"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = PlayerGui

--========================================================
-- SISTEMA DE MOVIMENTAÇÃO
--========================================================

local function MakeDraggable(object, handle, clickCallback)

    local dragging = false
    local moved = false
    local startPosition
    local startInput
    local activeInput
    local dragType

    handle.InputBegan:Connect(function(input)

        if input.UserInputType == Enum.UserInputType.MouseButton1 then

            dragging = true
            moved = false
            dragType = "Mouse"
            startInput = input.Position
            startPosition = object.Position

        elseif input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            moved = false
            dragType = "Touch"
            activeInput = input
            startInput = input.Position
            startPosition = object.Position

        end
    end)

    UIS.InputChanged:Connect(function(input)

        if not dragging then return end

        local validInput =
            (dragType == "Mouse"
                and input.UserInputType == Enum.UserInputType.MouseMovement)
            or (dragType == "Touch" and input == activeInput)

        if not validInput then return end

        local delta = input.Position - startInput

        if delta.Magnitude > 4 then
            moved = true
        end

        if moved then

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )

        end
    end)

    UIS.InputEnded:Connect(function(input)

        local ended =
            (dragType == "Mouse"
                and input.UserInputType == Enum.UserInputType.MouseButton1)
            or (dragType == "Touch" and input == activeInput)

        if not dragging or not ended then return end

        if not moved and clickCallback then
            clickCallback()
        end

        dragging = false
        activeInput = nil
        dragType = nil
    end)
end

--========================================================
-- MENU
--========================================================

local Menu = Instance.new("Frame")
Menu.Name = "MainMenu"
Menu.Size = UDim2.fromOffset(MENU_WIDTH,MENU_HEIGHT)
Menu.Position = UDim2.new(0.5,-MENU_WIDTH/2,0.5,-MENU_HEIGHT/2)
Menu.BackgroundColor3 = DARK
Menu.BorderSizePixel = 0
Menu.ClipsDescendants = true
Menu.Visible = false
Menu.Parent = GUI

Instance.new("UICorner",Menu).CornerRadius =
    UDim.new(0,12)

local MenuStroke = Instance.new("UIStroke")
MenuStroke.Color = RED
MenuStroke.Thickness = 1.5
MenuStroke.Transparency = 0.2
MenuStroke.Parent = Menu

--========================================================
-- IMAGEM DE FUNDO
--========================================================

local Background = Instance.new("ImageLabel")
Background.Name = "Background"
Background.Size = UDim2.fromScale(1,1)
Background.BackgroundTransparency = 1
Background.Image = MENU_IMAGE
Background.ScaleType = Enum.ScaleType.Stretch
Background.ZIndex = 1
Background.Parent = Menu

local Overlay = Instance.new("Frame")
Overlay.Name = "Overlay"
Overlay.Size = UDim2.fromScale(1,1)
Overlay.BackgroundColor3 = Color3.fromRGB(8,8,10)
Overlay.BackgroundTransparency = OVERLAY_TRANSPARENCY
Overlay.BorderSizePixel = 0
Overlay.ZIndex = 2
Overlay.Parent = Menu

--========================================================
-- CABEÇALHO
--========================================================

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1,-24,0,65)
Header.Position = UDim2.fromOffset(12,0)
Header.BackgroundTransparency = 1
Header.ZIndex = 3
Header.Parent = Menu

local Title = Instance.new("TextLabel")
Title.Name = "HubTitle"
Title.Size = UDim2.new(1,-50,0,27)
Title.Position = UDim2.fromOffset(7,13)
Title.BackgroundTransparency = 1
Title.Text = "A D M I M  H U B"
Title.TextColor3 = WHITE
Title.TextSize = 17
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 4
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Name = "Subtitle"
Subtitle.Size = UDim2.new(1,-50,0,16)
Subtitle.Position = UDim2.fromOffset(8,40)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "CONTROL PANEL"
Subtitle.TextColor3 = GRAY
Subtitle.TextSize = 9
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.ZIndex = 4
Subtitle.Parent = Header

-- BOTÃO FECHAR

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.fromOffset(30,30)
CloseButton.Position = UDim2.new(1,-34,0,12)
CloseButton.BackgroundColor3 = Color3.fromRGB(28,28,31)
CloseButton.BackgroundTransparency = 0.15
CloseButton.BorderSizePixel = 0
CloseButton.Text = "×"
CloseButton.TextColor3 = WHITE
CloseButton.TextSize = 22
CloseButton.Font = Enum.Font.Gotham
CloseButton.ZIndex = 5
CloseButton.Parent = Header

Instance.new("UICorner",CloseButton).CornerRadius =
    UDim.new(0,8)

CloseButton.Activated:Connect(function()
    Menu.Visible = false
end)

local HeaderLine = Instance.new("Frame")
HeaderLine.Name = "HeaderDivider"
HeaderLine.Size = UDim2.new(1,-10,0,1)
HeaderLine.Position = UDim2.new(0,5,1,-1)
HeaderLine.BackgroundColor3 = LINE
HeaderLine.BackgroundTransparency = 0.4
HeaderLine.BorderSizePixel = 0
HeaderLine.ZIndex = 4
HeaderLine.Parent = Header

MakeDraggable(Menu,Header)

--========================================================
-- BARRA LATERAL
--========================================================

local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0,112,1,-82)
Sidebar.Position = UDim2.fromOffset(10,73)
Sidebar.BackgroundColor3 = Color3.fromRGB(12,12,15)
Sidebar.BackgroundTransparency = SIDEBAR_TRANSPARENCY
Sidebar.BorderSizePixel = 0
Sidebar.ZIndex = 3
Sidebar.Parent = Menu

Instance.new("UICorner",Sidebar).CornerRadius =
    UDim.new(0,9)

local SidebarStroke = Instance.new("UIStroke")
SidebarStroke.Color = LINE
SidebarStroke.Transparency = 0.55
SidebarStroke.Parent = Sidebar

local PagesTitle = Instance.new("TextLabel")
PagesTitle.Name = "PagesTitle"
PagesTitle.Size = UDim2.new(1,-18,0,22)
PagesTitle.Position = UDim2.fromOffset(9,9)
PagesTitle.BackgroundTransparency = 1
PagesTitle.Text = "PÁGINAS"
PagesTitle.TextColor3 = GRAY
PagesTitle.TextSize = 10
PagesTitle.Font = Enum.Font.GothamBold
PagesTitle.TextXAlignment = Enum.TextXAlignment.Left
PagesTitle.ZIndex = 4
PagesTitle.Parent = Sidebar

local PageButtons = Instance.new("Frame")
PageButtons.Name = "PageButtons"
PageButtons.Size = UDim2.new(1,-12,1,-43)
PageButtons.Position = UDim2.fromOffset(6,37)
PageButtons.BackgroundTransparency = 1
PageButtons.ZIndex = 4
PageButtons.Parent = Sidebar

local PageLayout = Instance.new("UIListLayout")
PageLayout.Padding = UDim.new(0,5)
PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
PageLayout.Parent = PageButtons

--========================================================
-- ÁREA DAS PÁGINAS
--========================================================

local PageArea = Instance.new("Frame")
PageArea.Name = "PageArea"
PageArea.Size = UDim2.new(1,-134,1,-82)
PageArea.Position = UDim2.fromOffset(132,73)
PageArea.BackgroundColor3 = Color3.fromRGB(10,10,13)
PageArea.BackgroundTransparency = PANEL_TRANSPARENCY
PageArea.BorderSizePixel = 0
PageArea.ClipsDescendants = true
PageArea.ZIndex = 3
PageArea.Parent = Menu

Instance.new("UICorner",PageArea).CornerRadius =
    UDim.new(0,9)

local PageStroke = Instance.new("UIStroke")
PageStroke.Color = LINE
PageStroke.Transparency = 0.55
PageStroke.Parent = PageArea

--========================================================
-- FUNÇÃO PARA CRIAR PÁGINAS
--========================================================

local function CreatePage(name)

    local Page = Instance.new("ScrollingFrame")
    Page.Name = name
    Page.Size = UDim2.new(1,-10,1,-10)
    Page.Position = UDim2.fromOffset(5,5)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 3
    Page.ScrollBarImageColor3 = Color3.fromRGB(165,165,170)
    Page.CanvasSize = UDim2.fromOffset(0,0)
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Page.ScrollingDirection = Enum.ScrollingDirection.Y
    Page.Visible = false
    Page.ZIndex = 4
    Page.Parent = PageArea

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0,9)
    Padding.PaddingLeft = UDim.new(0,9)
    Padding.PaddingRight = UDim.new(0,9)
    Padding.PaddingBottom = UDim.new(0,8)
    Padding.Parent = Page

    local Layout = Instance.new("UIListLayout")
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Padding = UDim.new(0,7)
    Layout.Parent = Page

    return Page
end

local HomePage = CreatePage("HomePage")
local SettingsPage = CreatePage("SettingsPage")

--========================================================
-- SISTEMA DE NAVEGAÇÃO
--========================================================

local CurrentPage = HomePage

local function ShowPage(page)

    HomePage.Visible = false
    SettingsPage.Visible = false

    page.Visible = true
    CurrentPage = page
end

--========================================================
-- PÁGINA INICIAL
--========================================================

local Welcome = Instance.new("TextLabel")
Welcome.Name = "Welcome"
Welcome.Size = UDim2.new(1,-5,0,25)
Welcome.BackgroundTransparency = 1
Welcome.Text = "BEM-VINDO AO ADMIM HUB!"
Welcome.TextColor3 = WHITE
Welcome.TextSize = 14
Welcome.Font = Enum.Font.GothamBold
Welcome.TextXAlignment = Enum.TextXAlignment.Left
Welcome.LayoutOrder = 1
Welcome.ZIndex = 5
Welcome.Parent = HomePage

local PlayerWelcome = Instance.new("TextLabel")
PlayerWelcome.Name = "PlayerWelcome"
PlayerWelcome.Size = UDim2.new(1,-5,0,19)
PlayerWelcome.BackgroundTransparency = 1
PlayerWelcome.Text = "Olá, "..Player.DisplayName.."!!!"
PlayerWelcome.TextColor3 = GRAY
PlayerWelcome.TextSize = 11
PlayerWelcome.Font = Enum.Font.GothamMedium
PlayerWelcome.TextXAlignment = Enum.TextXAlignment.Left
PlayerWelcome.LayoutOrder = 2
PlayerWelcome.ZIndex = 5
PlayerWelcome.Parent = HomePage

--========================================================
-- AVATAR E STATUS
--========================================================

local PlayerCard = Instance.new("Frame")
PlayerCard.Name = "PlayerCard"
PlayerCard.Size = UDim2.new(1,-5,0,66)
PlayerCard.BackgroundTransparency = 1
PlayerCard.LayoutOrder = 3
PlayerCard.ZIndex = 5
PlayerCard.Parent = HomePage

local Avatar = Instance.new("ImageLabel")
Avatar.Name = "PlayerAvatar"
Avatar.Size = UDim2.fromOffset(52,52)
Avatar.Position = UDim2.fromOffset(2,7)
Avatar.BackgroundColor3 = Color3.fromRGB(30,30,33)
Avatar.BorderSizePixel = 0
Avatar.ZIndex = 6
Avatar.Parent = PlayerCard

Instance.new("UICorner",Avatar).CornerRadius =
    UDim.new(0,8)

task.spawn(function()

    local success,image = pcall(function()

        return Players:GetUserThumbnailAsync(
            Player.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size150x150
        )

    end)

    if success then
        Avatar.Image = image
    end
end)

local PlayerName = Instance.new("TextLabel")
PlayerName.Name = "PlayerName"
PlayerName.Size = UDim2.new(1,-70,0,22)
PlayerName.Position = UDim2.fromOffset(64,11)
PlayerName.BackgroundTransparency = 1
PlayerName.Text = Player.DisplayName
PlayerName.TextColor3 = WHITE
PlayerName.TextSize = 12
PlayerName.Font = Enum.Font.GothamBold
PlayerName.TextXAlignment = Enum.TextXAlignment.Left
PlayerName.TextTruncate = Enum.TextTruncate.AtEnd
PlayerName.ZIndex = 6
PlayerName.Parent = PlayerCard

local Online = Instance.new("TextLabel")
Online.Name = "OnlineStatus"
Online.Size = UDim2.new(1,-70,0,18)
Online.Position = UDim2.fromOffset(64,34)
Online.BackgroundTransparency = 1
Online.Text = "●  ONLINE"
Online.TextColor3 = Color3.fromRGB(75,205,125)
Online.TextSize = 10
Online.Font = Enum.Font.GothamBold
Online.TextXAlignment = Enum.TextXAlignment.Left
Online.ZIndex = 6
Online.Parent = PlayerCard

--========================================================
-- INFORMAÇÕES DO SERVIDOR
--========================================================

local ServerTitle = Instance.new("TextLabel")
ServerTitle.Name = "ServerTitle"
ServerTitle.Size = UDim2.new(1,-5,0,19)
ServerTitle.BackgroundTransparency = 1
ServerTitle.Text = "INFORMAÇÕES DO SERVIDOR"
ServerTitle.TextColor3 = GRAY
ServerTitle.TextSize = 10
ServerTitle.Font = Enum.Font.GothamBold
ServerTitle.TextXAlignment = Enum.TextXAlignment.Left
ServerTitle.LayoutOrder = 4
ServerTitle.ZIndex = 5
ServerTitle.Parent = HomePage

-- FAIXA HORIZONTAL DE ESTATÍSTICAS

local StatsContainer = Instance.new("Frame")
StatsContainer.Name = "ServerStats"
StatsContainer.Size = UDim2.new(1,-5,0,55)
StatsContainer.BackgroundTransparency = 1
StatsContainer.LayoutOrder = 5
StatsContainer.ZIndex = 5
StatsContainer.Parent = HomePage

local function CreateStat(name,order)

    local Cell = Instance.new("Frame")
    Cell.Name = name.."Cell"
    Cell.Size = UDim2.new(1/3,0,1,0)
    Cell.Position = UDim2.new((order-1)/3,0,0,0)
    Cell.BackgroundTransparency = 1
    Cell.ZIndex = 6
    Cell.Parent = StatsContainer

    local Label = Instance.new("TextLabel")
    Label.Name = "Label"
    Label.Size = UDim2.new(1,-10,0,16)
    Label.Position = UDim2.fromOffset(2,3)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = GRAY
    Label.TextSize = 9
    Label.Font = Enum.Font.GothamBold
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.ZIndex = 7
    Label.Parent = Cell

    local Value = Instance.new("TextLabel")
    Value.Name = "Value"
    Value.Size = UDim2.new(1,-10,0,26)
    Value.Position = UDim2.fromOffset(2,20)
    Value.BackgroundTransparency = 1
    Value.Text = "--"
    Value.TextColor3 = WHITE
    Value.TextSize = 17
    Value.Font = Enum.Font.GothamBold
    Value.TextXAlignment = Enum.TextXAlignment.Left
    Value.ZIndex = 7
    Value.Parent = Cell

    return Value
end

local PlayerCount = CreateStat("JOGADORES",1)
local FPSValue = CreateStat("FPS",2)
local PingValue = CreateStat("PING",3)

-- DIVISÓRIAS VERTICAIS

for i = 1,2 do

    local Divider = Instance.new("Frame")
    Divider.Name = "StatDivider"..i
    Divider.Size = UDim2.new(0,1,0,39)
    Divider.Position = UDim2.new(i/3,0,0,8)
    Divider.BackgroundColor3 = LINE
    Divider.BackgroundTransparency = 0.2
    Divider.BorderSizePixel = 0
    Divider.ZIndex = 7
    Divider.Parent = StatsContainer

end

--========================================================
-- ATUALIZAÇÃO DE JOGADORES
--========================================================

local function UpdatePlayers()
    PlayerCount.Text = tostring(#Players:GetPlayers())
end

Players.PlayerAdded:Connect(UpdatePlayers)
Players.PlayerRemoving:Connect(UpdatePlayers)

UpdatePlayers()

--========================================================
-- FPS
--========================================================

local Frames = 0
local Elapsed = 0

RunService.RenderStepped:Connect(function(deltaTime)

    Frames += 1
    Elapsed += deltaTime

    if Elapsed >= 0.5 then

        local FPS = math.floor(Frames/Elapsed+0.5)

        FPSValue.Text = tostring(FPS)

        Frames = 0
        Elapsed = 0

    end
end)

--========================================================
-- PING
--========================================================

task.spawn(function()

    while GUI.Parent do

        local success,ping = pcall(function()

            return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()

        end)

        if success and type(ping) == "number" then
            PingValue.Text = tostring(math.floor(ping+0.5)).." ms"
        else
            PingValue.Text = "-- ms"
        end

        task.wait(1)

    end
end)

--========================================================
-- BOTÕES DE NAVEGAÇÃO
--========================================================

local function CreatePageButton(name,text,order)

    local Button = Instance.new("TextButton")
    Button.Name = name
    Button.Size = UDim2.new(1,0,0,30)
    Button.BackgroundColor3 = Color3.fromRGB(25,25,29)
    Button.BackgroundTransparency = 0.35
    Button.BorderSizePixel = 0
    Button.Text = text
    Button.TextColor3 = WHITE
    Button.TextSize = 11
    Button.Font = Enum.Font.GothamMedium
    Button.TextXAlignment = Enum.TextXAlignment.Left
    Button.LayoutOrder = order
    Button.ZIndex = 5
    Button.Parent = PageButtons

    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0,10)
    Padding.Parent = Button

    Instance.new("UICorner",Button).CornerRadius =
        UDim.new(0,6)

    return Button
end

local HomeButton = CreatePageButton(
    "HomeButton",
    "⌂   Início",
    1
)

local SettingsButton = CreatePageButton(
    "SettingsButton",
    "⚙   Config.",
    2
)

local function UpdateNavigation()

    HomeButton.BackgroundColor3 =
        CurrentPage == HomePage and RED
        or Color3.fromRGB(25,25,29)

    SettingsButton.BackgroundColor3 =
        CurrentPage == SettingsPage and RED
        or Color3.fromRGB(25,25,29)
end

HomeButton.Activated:Connect(function()
    ShowPage(HomePage)
    UpdateNavigation()
end)

SettingsButton.Activated:Connect(function()
    ShowPage(SettingsPage)
    UpdateNavigation()
end)

--========================================================
-- PÁGINA DE CONFIGURAÇÕES
--========================================================

local SettingsTitle = Instance.new("TextLabel")
SettingsTitle.Name = "SettingsTitle"
SettingsTitle.Size = UDim2.new(1,-5,0,25)
SettingsTitle.BackgroundTransparency = 1
SettingsTitle.Text = "CONFIGURAÇÕES DO MENU"
SettingsTitle.TextColor3 = WHITE
SettingsTitle.TextSize = 13
SettingsTitle.Font = Enum.Font.GothamBold
SettingsTitle.TextXAlignment = Enum.TextXAlignment.Left
SettingsTitle.LayoutOrder = 1
SettingsTitle.ZIndex = 5
SettingsTitle.Parent = SettingsPage

local SettingsSubtitle = Instance.new("TextLabel")
SettingsSubtitle.Name = "SettingsSubtitle"
SettingsSubtitle.Size = UDim2.new(1,-5,0,20)
SettingsSubtitle.BackgroundTransparency = 1
SettingsSubtitle.Text = "Personalize a aparência do painel."
SettingsSubtitle.TextColor3 = GRAY
SettingsSubtitle.TextSize = 10
SettingsSubtitle.Font = Enum.Font.Gotham
SettingsSubtitle.TextXAlignment = Enum.TextXAlignment.Left
SettingsSubtitle.LayoutOrder = 2
SettingsSubtitle.ZIndex = 5
SettingsSubtitle.Parent = SettingsPage


--========================================================
-- FUNÇÕES VISUAIS DAS CONFIGURAÇÕES
--========================================================

local function CreateSection(text,order)

    local Label = Instance.new("TextLabel")
    Label.Name = "Section_"..text
    Label.Size = UDim2.new(1,-5,0,22)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(220,180,180)
    Label.TextSize = 10
    Label.Font = Enum.Font.GothamBold
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.LayoutOrder = order
    Label.ZIndex = 5
    Label.Parent = SettingsPage

    return Label
end

local function CreateSettingButton(name,text,order,callback)
  local Button = Instance.new("TextButton")
    Button.Name = name
    Button.Size = UDim2.new(1,-5,0,34)
    Button.BackgroundColor3 = Color3.fromRGB(15,15,18)
    Button.BackgroundTransparency = 0.38
    Button.BorderSizePixel = 0
    Button.Text = text
    Button.TextColor3 = WHITE
    Button.TextSize = 10
    Button.Font = Enum.Font.GothamMedium
    Button.LayoutOrder = order
    Button.ZIndex = 5
    Button.Parent = SettingsPage

    Instance.new("UICorner",Button).CornerRadius =
        UDim.new(0,6)

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = LINE
    Stroke.Transparency = 0.7
    Stroke.Parent = Button

    Button.Activated:Connect(callback)

    return Button
end
local function CreateSettingLabel(name,text,order)

    local Label = Instance.new("TextLabel")
    Label.Name = name
    Label.Size = UDim2.new(1,-5,0,19)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = GRAY
    Label.TextSize = 10
    Label.Font = Enum.Font.GothamMedium
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.LayoutOrder = order
    Label.ZIndex = 5
    Label.Parent = SettingsPage

    return Label
end
--========================================================
-- TAMANHO DO MENU
--========================================================

CreateSection("TAMANHO DO PAINEL",3)

local WidthLabel = CreateSettingLabel(
    "WidthLabel",
    "Largura: "..MENU_WIDTH.." px",
    4
)

CreateSettingButton(
    "WidthMinus",
    "−   Diminuir largura",
    5,
    function()

        MENU_WIDTH = math.clamp(MENU_WIDTH-20,280,600)

        Menu.Size = UDim2.fromOffset(MENU_WIDTH,MENU_HEIGHT)
        WidthLabel.Text = "Largura: "..MENU_WIDTH.." px"

    end
)
CreateSettingButton(
    "WidthPlus",
    "+   Aumentar largura",
    6,
    function()

        MENU_WIDTH = math.clamp(MENU_WIDTH+20,280,600)

        Menu.Size = UDim2.fromOffset(MENU_WIDTH,MENU_HEIGHT)
        WidthLabel.Text = "Largura: "..MENU_WIDTH.." px"

    end
)

local HeightLabel = CreateSettingLabel(
    "HeightLabel",
    "Altura: "..MENU_HEIGHT.." px",
    7
)

CreateSettingButton(
    "HeightMinus",
    "−   Diminuir altura",
    8,
    function()
    MENU_HEIGHT = math.clamp(MENU_HEIGHT-20,250,600)

        Menu.Size = UDim2.fromOffset(MENU_WIDTH,MENU_HEIGHT)
        HeightLabel.Text = "Altura: "..MENU_HEIGHT.." px"

    end
)

CreateSettingButton(
    "HeightPlus",
    "+   Aumentar altura",
    9,
    function()

        MENU_HEIGHT = math.clamp(MENU_HEIGHT+20,250,600)

        Menu.Size = UDim2.fromOffset(MENU_WIDTH,MENU_HEIGHT)
        HeightLabel.Text = "Altura: "..MENU_HEIGHT.." px"

    end
)
--========================================================
-- TRANSPARÊNCIA
--========================================================

CreateSection("TRANSPARÊNCIA DOS PAINÉIS",10)

local TransparencyLabel = CreateSettingLabel(
    "TransparencyLabel",
    "Transparência: "..math.floor(PANEL_TRANSPARENCY*100).."%", 
    11
)

CreateSettingButton(
    "TransparencyMinus",
    "−   Menos transparência",
    12,
    function()

        PANEL_TRANSPARENCY =
            math.clamp(PANEL_TRANSPARENCY-0.05,0.05,0.95)

        PageArea.BackgroundTransparency = PANEL_TRANSPARENCY
    Sidebar.BackgroundTransparency =
            math.clamp(PANEL_TRANSPARENCY,0.05,0.95)

        TransparencyLabel.Text =
            "Transparência: "..math.floor(PANEL_TRANSPARENCY*100).."%"

    end
)

CreateSettingButton(
    "TransparencyPlus",
    "+   Mais transparência",
    13,
    function()

        PANEL_TRANSPARENCY =
            math.clamp(PANEL_TRANSPARENCY+0.05,0.05,0.95)

        PageArea.BackgroundTransparency = PANEL_TRANSPARENCY

        Sidebar.BackgroundTransparency =
            math.clamp(PANEL_TRANSPARENCY,0.05,0.95)

        TransparencyLabel.Text =
            "Transparência: "..math.floor(PANEL_TRANSPARENCY*100).."%"

    end
)
--========================================================
-- IMAGEM DE FUNDO
--========================================================

CreateSection("IMAGEM DE FUNDO",14)

CreateSettingLabel(
    "ImageDescription",
    "Digite o ID da imagem para trocar o fundo:",
    15
)

local ImageBox = Instance.new("TextBox")
ImageBox.Name = "ImageIDInput"
ImageBox.Size = UDim2.new(1,-5,0,34)
ImageBox.BackgroundColor3 = Color3.fromRGB(15,15,18)
ImageBox.BackgroundTransparency = 0.25
ImageBox.BorderSizePixel = 0
ImageBox.Text = "9668855945"
ImageBox.PlaceholderText = "ID da imagem"
ImageBox.PlaceholderColor3 = GRAY
ImageBox.TextColor3 = WHITE
ImageBox.TextSize = 10
ImageBox.Font = Enum.Font.Gotham
ImageBox.ClearTextOnFocus = false
ImageBox.LayoutOrder = 16
ImageBox.ZIndex = 5
ImageBox.Parent = SettingsPage
Instance.new("UICorner",ImageBox).CornerRadius =
    UDim.new(0,6)

local ImageStroke = Instance.new("UIStroke")
ImageStroke.Color = LINE
ImageStroke.Transparency = 0.7
ImageStroke.Parent = ImageBox

CreateSettingButton(
    "ApplyImage",
    "Aplicar imagem de fundo",
    17,
    function()

        local id = ImageBox.Text:match("%d+")

        if id then
            Background.Image = "rbxassetid://"..id
        end

    end
)
CreateSettingButton(
    "RemoveImage",
    "Remover imagem de fundo",
    18,
    function()

        Background.Image = ""

    end
)

--========================================================
-- RESTAURAR CONFIGURAÇÕES
--========================================================

CreateSection("RESTAURAR",19)

CreateSettingButton(
    "ResetSettings",
    "RESTAURAR PADRÃO",
    20,
    function()

        MENU_WIDTH = 400
        MENU_HEIGHT = 350
    PANEL_TRANSPARENCY = 0.48
        SIDEBAR_TRANSPARENCY = 0.48
        OVERLAY_TRANSPARENCY = 0.55

        Menu.Size = UDim2.fromOffset(MENU_WIDTH,MENU_HEIGHT)

        PageArea.BackgroundTransparency = PANEL_TRANSPARENCY
        Sidebar.BackgroundTransparency = SIDEBAR_TRANSPARENCY
        Overlay.BackgroundTransparency = OVERLAY_TRANSPARENCY

        Background.Image = MENU_IMAGE
        ImageBox.Text = "9668855945"

        WidthLabel.Text = "Largura: "..MENU_WIDTH.." px"
        HeightLabel.Text = "Altura: "..MENU_HEIGHT.." px"

        TransparencyLabel.Text =
            "Transparência: "..math.floor(PANEL_TRANSPARENCY*100).."%"

    end
)
--========================================================
-- PÁGINA INICIAL PADRÃO
--========================================================

ShowPage(HomePage)
UpdateNavigation()

--========================================================
-- BOTÃO FLUTUANTE
--========================================================

local OpenButton = Instance.new("ImageButton")
OpenButton.Name = "OpenHubButton"
OpenButton.Size = UDim2.fromOffset(40,40)
OpenButton.Position = UDim2.new(0,20,0.5,-20)
OpenButton.BackgroundColor3 = Color3.fromRGB(15,15,18)
OpenButton.BorderSizePixel = 0
OpenButton.Image = OPEN_IMAGE
OpenButton.ScaleType = Enum.ScaleType.Crop
OpenButton.AutoButtonColor = true
OpenButton.ZIndex = 10
OpenButton.Parent = GUI
Instance.new("UICorner",OpenButton).CornerRadius =
    UDim.new(1,0)

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Color = RED
OpenStroke.Thickness = 1.5
OpenStroke.Parent = OpenButton

MakeDraggable(OpenButton,OpenButton,function()

    Menu.Visible = not Menu.Visible

end)

--========================================================
-- FINALIZAÇÃO
--========================================================

print("================================")
print("       ADMIM HUB V3")
print("       CARREGADO!")
print("================================")
