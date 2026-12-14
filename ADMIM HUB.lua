return function(Settings, Aimbot, ESP)
--========================================================
--                    ADMIM HUB V4
--             MENU + CONFIGURACOES + CHAT
--========================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--========================================================
-- CONFIGURACOES PADRAO
--========================================================

local DEFAULTS = {
    Width = 400,
    Height = 350,
    MenuMode = "NORMAL",
    Image = "",
    MenuColor = Color3.fromRGB(15,15,18),
    LineColor = Color3.fromRGB(75,75,80),
    TextColor = Color3.fromRGB(245,245,245),
    ChatEnabled = false,
    ChatTag = "/",
    ChatTransparency = 35
}

local Config = table.clone(DEFAULTS)
local SavedConfig = table.clone(DEFAULTS)

local OPEN_IMAGE = "rbxassetid://15934136165"
local RED = Color3.fromRGB(135,38,43)
local WHITE = Color3.fromRGB(245,245,245)
local GRAY = Color3.fromRGB(155,155,160)
local DARK = Color3.fromRGB(15,15,18)

local Images = {
    {Name="Sniper",ID="8870917009"},
    {Name="Soldados",ID="9668855945"},
    {Name="Ghost Call of Duty",ID="110369378001988"},
    {Name="Militar Brasil",ID="71437821949921"},
    {Name="Cute Girl",ID="11696860026"},
    {Name="Naruto e Sasuke",ID="7532953963"},
    {Name="Itachi",ID="6439629435"},
    {Name="Akatsuki",ID="6035939636"}
}

local Palettes = {
    {
        Name="Grafite",
        Color=Color3.fromRGB(15,15,18)
    },
    {
        Name="Preto",
        Color=Color3.fromRGB(5,5,5)
    },
    {
        Name="Cinza",
        Color=Color3.fromRGB(40,40,44)
    },
    {
        Name="Vermelho escuro",
        Color=Color3.fromRGB(45,12,15)
    },
    {
        Name="Azul escuro",
        Color=Color3.fromRGB(12,22,40)
    }
}

--========================================================
-- INTERFACE
--========================================================

local GUI = Instance.new("ScreenGui")
GUI.Name = "ADMIM_HUB"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = PlayerGui

--========================================================
-- MOVIMENTACAO
--========================================================

local function MakeDraggable(object,handle,callback)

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

        local valid =
            (dragType == "Mouse" and
            input.UserInputType == Enum.UserInputType.MouseMovement)
            or
            (dragType == "Touch" and input == activeInput)

        if not valid then return end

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
            (dragType == "Mouse" and
            input.UserInputType == Enum.UserInputType.MouseButton1)
            or
            (dragType == "Touch" and input == activeInput)

        if not dragging or not ended then return end

        if not moved and callback then
            callback()
        end

        dragging = false
        activeInput = nil
        dragType = nil
    end)
end

--========================================================
-- MENU PRINCIPAL
--========================================================

local Menu = Instance.new("Frame")
Menu.Name = "MainMenu"
Menu.Size = UDim2.fromOffset(Config.Width,Config.Height)
Menu.Position = UDim2.new(0.5,-200,0.5,-175)
Menu.BackgroundColor3 = Config.MenuColor
Menu.BorderSizePixel = 0
Menu.ClipsDescendants = true
Menu.Visible = false
Menu.Parent = GUI

Instance.new("UICorner",Menu).CornerRadius = UDim.new(0,12)

local MenuStroke = Instance.new("UIStroke")
MenuStroke.Color = RED
MenuStroke.Thickness = 1.5
MenuStroke.Parent = Menu

local Background = Instance.new("ImageLabel")
Background.Name = "Background"
Background.Size = UDim2.fromScale(1,1)
Background.BackgroundTransparency = 1
Background.Image = ""
Background.ScaleType = Enum.ScaleType.Stretch
Background.ZIndex = 1
Background.Visible = false
Background.Parent = Menu

local Overlay = Instance.new("Frame")
Overlay.Name = "Overlay"
Overlay.Size = UDim2.fromScale(1,1)
Overlay.BackgroundColor3 = Color3.fromRGB(8,8,10)
Overlay.BackgroundTransparency = 0.32
Overlay.BorderSizePixel = 0
Overlay.ZIndex = 2
Overlay.Parent = Menu

--========================================================
-- CABECALHO
--========================================================

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1,-24,0,65)
Header.Position = UDim2.fromOffset(12,0)
Header.BackgroundTransparency = 1
Header.ZIndex = 3
Header.Parent = Menu

local Title = Instance.new("TextLabel")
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
Subtitle.Size = UDim2.new(1,-50,0,16)
Subtitle.Position = UDim2.fromOffset(8,40)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "CONTROL PANEL"
Subtitle.TextColor3 = GRAY
Subtitle.TextSize = 9
Subtitle.Font = Enum.Font.Gotham
Subtitle.ZIndex = 4
Subtitle.Parent = Header

local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.fromOffset(30,30)
CloseButton.Position = UDim2.new(1,-34,0,12)
CloseButton.BackgroundColor3 = Color3.fromRGB(28,28,31)
CloseButton.BorderSizePixel = 0
CloseButton.Text = "×"
CloseButton.TextColor3 = WHITE
CloseButton.TextSize = 22
CloseButton.ZIndex = 5
CloseButton.Parent = Header

Instance.new("UICorner",CloseButton).CornerRadius = UDim.new(0,8)

CloseButton.Activated:Connect(function()
    Menu.Visible = false
end)

local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1,-10,0,1)
HeaderLine.Position = UDim2.new(0,5,1,-1)
HeaderLine.BackgroundColor3 = Config.LineColor
HeaderLine.BorderSizePixel = 0
HeaderLine.ZIndex = 4
HeaderLine.Parent = Header

MakeDraggable(Menu,Header)

--========================================================
-- SIDEBAR
--========================================================

local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0,112,1,-82)
Sidebar.Position = UDim2.fromOffset(10,73)
Sidebar.BackgroundColor3 = Color3.fromRGB(12,12,15)
Sidebar.BackgroundTransparency = 0.2
Sidebar.BorderSizePixel = 0
Sidebar.ZIndex = 3
Sidebar.Parent = Menu

Instance.new("UICorner",Sidebar).CornerRadius = UDim.new(0,9)

local SidebarStroke = Instance.new("UIStroke")
SidebarStroke.Color = Config.LineColor
SidebarStroke.Transparency = 0.55
SidebarStroke.Parent = Sidebar

local PagesTitle = Instance.new("TextLabel")
PagesTitle.Size = UDim2.new(1,-18,0,22)
PagesTitle.Position = UDim2.fromOffset(9,9)
PagesTitle.BackgroundTransparency = 1
PagesTitle.Text = "PÁGINAS"
PagesTitle.TextColor3 = GRAY
PagesTitle.TextSize = 10
PagesTitle.Font = Enum.Font.GothamBold
PagesTitle.ZIndex = 4
PagesTitle.Parent = Sidebar

local PageButtons = Instance.new("Frame")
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
-- AREA DAS PAGINAS
--========================================================

local PageArea = Instance.new("Frame")
PageArea.Name = "PageArea"
PageArea.Size = UDim2.new(1,-134,1,-82)
PageArea.Position = UDim2.fromOffset(132,73)
PageArea.BackgroundColor3 = Color3.fromRGB(10,10,13)
PageArea.BackgroundTransparency = 0.25
PageArea.BorderSizePixel = 0
PageArea.ClipsDescendants = true
PageArea.ZIndex = 3
PageArea.Parent = Menu

Instance.new("UICorner",PageArea).CornerRadius = UDim.new(0,9)

local PageStroke = Instance.new("UIStroke")
PageStroke.Color = Config.LineColor
PageStroke.Transparency = 0.55
PageStroke.Parent = PageArea

--========================================================
-- PAGINAS
--========================================================

local function CreatePage(name)

    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.new(1,-10,1,-10)
    page.Position = UDim2.fromOffset(5,5)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = GRAY
    page.CanvasSize = UDim2.fromOffset(0,0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.ScrollingDirection = Enum.ScrollingDirection.Y
    page.Visible = false
    page.ZIndex = 4
    page.Parent = PageArea

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0,9)
    padding.PaddingLeft = UDim.new(0,9)
    padding.PaddingRight = UDim.new(0,9)
    padding.PaddingBottom = UDim.new(0,8)
    padding.Parent = page

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0,7)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    return page
end

local HomePage = CreatePage("HomePage")
HomePage.Visible = true

local SettingsPage = CreatePage("SettingsPage")

local function ShowPage(page)

    HomePage.Visible = false
    SettingsPage.Visible = false

    page.Visible = true
end

--========================================================
-- ELEMENTOS DA PAGINA INICIAL
--========================================================

local function HomeLabel(text,size,color,height)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,-5,0,height or 22)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = color
    label.TextSize = size
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 5
    label.Parent = HomePage

    return label
end

HomeLabel("BEM-VINDO AO ADMIM HUB!",14,WHITE,25)
HomeLabel("Olá, "..Player.DisplayName.."!!!",11,GRAY,19)

local PlayerCard = Instance.new("Frame")
PlayerCard.Size = UDim2.new(1,-5,0,66)
PlayerCard.BackgroundTransparency = 1
PlayerCard.ZIndex = 5
PlayerCard.Parent = HomePage

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.fromOffset(52,52)
Avatar.Position = UDim2.fromOffset(2,7)
Avatar.BackgroundColor3 = Color3.fromRGB(30,30,33)
Avatar.BorderSizePixel = 0
Avatar.ZIndex = 6
Avatar.Parent = PlayerCard

Instance.new("UICorner",Avatar).CornerRadius = UDim.new(0,8)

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
PlayerName.Size = UDim2.new(1,-70,0,22)
PlayerName.Position = UDim2.fromOffset(64,11)
PlayerName.BackgroundTransparency = 1
PlayerName.Text = Player.DisplayName
PlayerName.TextColor3 = WHITE
PlayerName.TextSize = 12
PlayerName.Font = Enum.Font.GothamBold
PlayerName.TextXAlignment = Enum.TextXAlignment.Left
PlayerName.ZIndex = 6
PlayerName.Parent = PlayerCard

local Online = Instance.new("TextLabel")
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

HomeLabel("INFORMAÇÕES DO SERVIDOR",10,GRAY,19)

local StatsContainer = Instance.new("Frame")
StatsContainer.Size = UDim2.new(1,-5,0,55)
StatsContainer.BackgroundTransparency = 1
StatsContainer.ZIndex = 5
StatsContainer.Parent = HomePage

local function CreateStat(name,order)

    local cell = Instance.new("Frame")
    cell.Size = UDim2.new(1/3,0,1,0)
    cell.Position = UDim2.new((order-1)/3,0,0,0)
    cell.BackgroundTransparency = 1
    cell.ZIndex = 6
    cell.Parent = StatsContainer

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,-10,0,16)
    label.Position = UDim2.fromOffset(2,3)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = GRAY
    label.TextSize = 9
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 7
    label.Parent = cell

    local value = Instance.new("TextLabel")
    value.Size = UDim2.new(1,-10,0,26)
    value.Position = UDim2.fromOffset(2,20)
    value.BackgroundTransparency = 1
    value.Text = "--"
    value.TextColor3 = WHITE
    value.TextSize = 17
    value.Font = Enum.Font.GothamBold
    value.TextXAlignment = Enum.TextXAlignment.Left
    value.ZIndex = 7
    value.Parent = cell

    return value
end

local PlayerCount = CreateStat("JOGADORES",1)
local FPSValue = CreateStat("FPS",2)
local PingValue = CreateStat("PING",3)

for i=1,2 do

    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(0,1,0,39)
    divider.Position = UDim2.new(i/3,0,0,8)
    divider.BackgroundColor3 = Config.LineColor
    divider.BorderSizePixel = 0
    divider.ZIndex = 7
    divider.Parent = StatsContainer
end

local function UpdatePlayers()
    PlayerCount.Text = tostring(#Players:GetPlayers())
end

Players.PlayerAdded:Connect(UpdatePlayers)
Players.PlayerRemoving:Connect(UpdatePlayers)
UpdatePlayers()

local frames = 0
local elapsed = 0

RunService.RenderStepped:Connect(function(dt)

    frames += 1
    elapsed += dt

    if elapsed >= 0.5 then
        FPSValue.Text = tostring(math.floor(frames/elapsed+0.5))
        frames = 0
        elapsed = 0
    end
end)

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
-- BOTOES DE PAGINA
--========================================================

local function CreatePageButton(name,text,order,page)

    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(1,0,0,30)
    button.BackgroundColor3 = Color3.fromRGB(28,28,31)
    button.BackgroundTransparency = 0.35
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = WHITE
    button.TextSize = 11
    button.Font = Enum.Font.GothamMedium
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.LayoutOrder = order
    button.ZIndex = 5
    button.Parent = PageButtons

    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0,10)
    padding.Parent = button

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,6)

    button.Activated:Connect(function()
        ShowPage(page)
    end)

    return button
end

local HomeButton = CreatePageButton(
    "HomeButton","⌂   Início",1,HomePage
)

local SettingsButton = CreatePageButton(
    "SettingsButton","⚙   Config.",2,SettingsPage
)

--========================================================
-- COMPONENTES DAS CONFIGURACOES
--========================================================

local function Section(text)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,-5,0,22)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = WHITE
    label.TextSize = 11
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 5
    label.Parent = SettingsPage

    local line = Instance.new("Frame")
    line.Size = UDim2.new(1,-5,0,1)
    line.BackgroundColor3 = Config.LineColor
    line.BorderSizePixel = 0
    line.ZIndex = 5
    line.Parent = SettingsPage

    return label
end

local function SmallLabel(text)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,-5,0,18)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = GRAY
    label.TextSize = 10
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 5
    label.Parent = SettingsPage

    return label
end

local function NewButton(text,height)

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-5,0,height or 30)
    button.BackgroundColor3 = Color3.fromRGB(28,28,31)
    button.BackgroundTransparency = 0.12
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = WHITE
    button.TextSize = 10
    button.Font = Enum.Font.GothamMedium
    button.ZIndex = 5
    button.Parent = SettingsPage

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,6)

    return button
end

local function NewTextBox(placeholder,default)

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1,-5,0,30)
    box.BackgroundColor3 = Color3.fromRGB(25,25,29)
    box.BorderSizePixel = 0
    box.Text = tostring(default or "")
    box.PlaceholderText = placeholder
    box.PlaceholderColor3 = GRAY
    box.TextColor3 = WHITE
    box.TextSize = 11
    box.Font = Enum.Font.Gotham
    box.ClearTextOnFocus = false
    box.ZIndex = 6
    box.Parent = SettingsPage

    Instance.new("UICorner",box).CornerRadius = UDim.new(0,6)

    return box
end

--========================================================
-- TAMANHO DO MENU
--========================================================

Section("TAMANHO DO MENU")

SmallLabel("LARGURA (L)  |  50 A 500 PX")

local WidthBox = NewTextBox("Largura",Config.Width)
WidthBox:GetPropertyChangedSignal("Text"):Connect(function()
    WidthBox.Text = WidthBox.Text:gsub("%D",""):sub(1,3)
end)

local WidthApply = NewButton("APLICAR LARGURA")

WidthApply.Activated:Connect(function()

    local value = tonumber(WidthBox.Text)
    if not value then return end

    Config.Width = math.clamp(value,50,500)
    Menu.Size = UDim2.fromOffset(Config.Width,Config.Height)
end)

SmallLabel("ALTURA (A)  |  50 A 500 PX")

local HeightBox = NewTextBox("Altura",Config.Height)
HeightBox:GetPropertyChangedSignal("Text"):Connect(function()
    HeightBox.Text = HeightBox.Text:gsub("%D",""):sub(1,3)
end)

local HeightApply = NewButton("APLICAR ALTURA")

HeightApply.Activated:Connect(function()

    local value = tonumber(HeightBox.Text)
    if not value then return end

    Config.Height = math.clamp(value,50,500)
    Menu.Size = UDim2.fromOffset(Config.Width,Config.Height)
--========================================================
-- CONTEUDO DO MENU
--========================================================

Section("CONTEÚDO DO MENU")

local NormalButton = NewButton("MENU NORMAL  |  SEM IMAGEM DE ID")

local ImagePanel = Instance.new("Frame")
ImagePanel.Name = "ImagePanel"
ImagePanel.Size = UDim2.new(1,-5,0,0)
ImagePanel.BackgroundColor3 = Color3.fromRGB(20,20,23)
ImagePanel.BorderSizePixel = 0
ImagePanel.ClipsDescendants = true
ImagePanel.Visible = false
ImagePanel.ZIndex = 6
ImagePanel.Parent = SettingsPage

Instance.new("UICorner",ImagePanel).CornerRadius = UDim.new(0,6)
local ImagePanelLayout = Instance.new("UIListLayout")
ImagePanelLayout.Padding = UDim.new(0,4)
ImagePanelLayout.SortOrder = Enum.SortOrder.LayoutOrder
ImagePanelLayout.Parent = ImagePanel

local ImagePanelPadding = Instance.new("UIPadding")
ImagePanelPadding.PaddingTop = UDim.new(0,5)
ImagePanelPadding.PaddingBottom = UDim.new(0,5)
ImagePanelPadding.PaddingLeft = UDim.new(0,5)
ImagePanelPadding.PaddingRight = UDim.new(0,5)
ImagePanelPadding.Parent = ImagePanel

local imageOpen = false

local ImageToggle = NewButton("MENU ID  |  ESCOLHER IMAGEM")

ImageToggle.Activated:Connect(function()

    imageOpen = not imageOpen
    ImagePanel.Visible = imageOpen

    if imageOpen then
        ImagePanel.Size = UDim2.new(1,-5,0,0)
task.defer(function()
            ImagePanel.Size = UDim2.new(1,-5,0,math.min(
                ImagePanelLayout.AbsoluteContentSize.Y+10,250
            ))
        end)
    else
        ImagePanel.Size = UDim2.new(1,-5,0,0)
    end
end)

local function SelectNormal()

    Config.MenuMode = "NORMAL"
    Config.Image = ""

    Background.Image = ""
    Background.Visible = false
    Overlay.BackgroundTransparency = 0.15
    Menu.BackgroundColor3 = Config.MenuColor
end

NormalButton.Activated:Connect(SelectNormal)

local function SelectImage(item)

    Config.MenuMode = "IMAGE"
    Config.Image = item.ID

    Background.Image = "rbxassetid://"..item.ID
    Background.Visible = true
Overlay.BackgroundTransparency = 0.32
end

for _,item in ipairs(Images) do

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,0,0,28)
    button.BackgroundColor3 = Color3.fromRGB(35,35,39)
    button.BorderSizePixel = 0
    button.Text = item.Name.."   |   ID: "..item.ID
    button.TextColor3 = WHITE
    button.TextSize = 9
    button.Font = Enum.Font.Gotham
    button.ZIndex = 7
    button.Parent = ImagePanel

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,5)

    button.Activated:Connect(function()
        SelectImage(item)
    end)
end
--========================================================
-- PALETAS DE CORES
--========================================================

Section("PALETAS DE CORES")

local function CreatePaletteSelector(title,applyCallback)

    SmallLabel(title)

    local index = 1
    local button = NewButton(Palettes[index].Name.."  |  ALTERAR")

    button.Activated:Connect(function()

        index += 1
        if index > #Palettes then index = 1 end

        button.Text = Palettes[index].Name.."  |  ALTERAR"
        applyCallback(Palettes[index].Color)
    end)

    return button
end
CreatePaletteSelector("COR DO MENU",function(color)

    Config.MenuColor = color

    if Config.MenuMode == "NORMAL" then
        Menu.BackgroundColor3 = color
    end
end)

CreatePaletteSelector("COR DAS LINHAS",function(color)

    Config.LineColor = color
    MenuStroke.Color = color
    SidebarStroke.Color = color
    PageStroke.Color = color
    HeaderLine.BackgroundColor3 = color
end)

CreatePaletteSelector("COR DAS ESCRITAS",function(color)

    Config.TextColor = color
    Title.TextColor3 = color
    Welcome.TextColor3 = color
    PlayerName.TextColor3 = color
end)
--========================================================
-- CHAT ADMIM
--========================================================

Section("CHAT ADMIM")

local ChatToggle = NewButton("ATIVAR CHAT ADMIM: NÃO")

local ChatFrame = Instance.new("Frame")
ChatFrame.Name = "AdminChat"
ChatFrame.Size = UDim2.fromOffset(260,105)
ChatFrame.Position = UDim2.new(0,20,0.65,0)
ChatFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
ChatFrame.BackgroundTransparency = 0.65
ChatFrame.BorderSizePixel = 0
ChatFrame.Visible = false
ChatFrame.ZIndex = 20
ChatFrame.Parent = GUI

Instance.new("UICorner",ChatFrame).CornerRadius = UDim.new(0,9)

local ChatStroke = Instance.new("UIStroke")
ChatStroke.Color = RED
ChatStroke.Transparency = 0.3
ChatStroke.Parent = ChatFrame
local ChatHeader = Instance.new("TextLabel")
ChatHeader.Size = UDim2.new(1,-12,0,25)
ChatHeader.Position = UDim2.fromOffset(6,3)
ChatHeader.BackgroundTransparency = 1
ChatHeader.Text = "ADMIM CHAT"
ChatHeader.TextColor3 = WHITE
ChatHeader.TextSize = 11
ChatHeader.Font = Enum.Font.GothamBold
ChatHeader.TextXAlignment = Enum.TextXAlignment.Left
ChatHeader.ZIndex = 21
ChatHeader.Parent = ChatFrame

local ChatInput = Instance.new("TextBox")
ChatInput.Size = UDim2.new(1,-52,0,32)
ChatInput.Position = UDim2.new(0,7,1,-39)
ChatInput.BackgroundColor3 = Color3.fromRGB(25,25,25)
ChatInput.BackgroundTransparency = 0.1
ChatInput.BorderSizePixel = 0
ChatInput.PlaceholderText = "Digite um comando..."
ChatInput.PlaceholderColor3 = GRAY
ChatInput.Text = ""
ChatInput.TextColor3 = WHITE
ChatInput.TextSize = 11
ChatInput.Font = Enum.Font.Gotham
ChatInput.ClearTextOnFocus = false
ChatInput.ZIndex = 22
ChatInput.Parent = ChatFrame
Instance.new("UICorner",ChatInput).CornerRadius = UDim.new(0,5)

local SendButton = Instance.new("TextButton")
SendButton.Size = UDim2.fromOffset(36,32)
SendButton.Position = UDim2.new(1,-43,1,-39)
SendButton.BackgroundColor3 = RED
SendButton.BorderSizePixel = 0
SendButton.Text = ">"
SendButton.TextColor3 = WHITE
SendButton.TextSize = 16
SendButton.ZIndex = 22
SendButton.Parent = ChatFrame

Instance.new("UICorner",SendButton).CornerRadius = UDim.new(0,5)

MakeDraggable(ChatFrame,ChatHeader)

local ChatTagLabel = SmallLabel("TAG DOS COMANDOS")

local ChatTagBox = NewTextBox("Exemplo: / ; : !",Config.ChatTag)
ChatTagBox.ClearTextOnFocus = false

ChatTagBox.FocusLost:Connect(function()
local value = ChatTagBox.Text

    if value == "" then
        value = "/"
    end

    if #value > 4 then
        value = value:sub(1,4)
    end

    Config.ChatTag = value
    ChatTagBox.Text = value
end)
--========================================================
-- TRANSPARENCIA DO CHAT
--========================================================

SmallLabel("TRANSPARÊNCIA DO CHAT  |  1 A 100")

local TransparencyValue = Instance.new("TextLabel")
TransparencyValue.Size = UDim2.new(1,-5,0,20)
TransparencyValue.BackgroundTransparency = 1
TransparencyValue.Text = tostring(Config.ChatTransparency)
TransparencyValue.TextColor3 = WHITE
TransparencyValue.TextSize = 11
TransparencyValue.Font = Enum.Font.GothamBold
TransparencyValue.ZIndex = 5
TransparencyValue.Parent = SettingsPage
local Slider = Instance.new("Frame")
Slider.Size = UDim2.new(1,-5,0,8)
Slider.BackgroundColor3 = Color3.fromRGB(55,55,60)
Slider.BorderSizePixel = 0
Slider.Active = true
Slider.ZIndex = 6
Slider.Parent = SettingsPage

Instance.new("UICorner",Slider).CornerRadius = UDim.new(1,0)

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(Config.ChatTransparency/100,0,1,0)
SliderFill.BackgroundColor3 = RED
SliderFill.BorderSizePixel = 0
SliderFill.ZIndex = 7
SliderFill.Parent = Slider

Instance.new("UICorner",SliderFill).CornerRadius = UDim.new(1,0)

local SliderKnob = Instance.new("Frame")
SliderKnob.Size = UDim2.fromOffset(14,14)
SliderKnob.AnchorPoint = Vector2.new(0.5,0.5)
SliderKnob.Position = UDim2.new(Config.ChatTransparency/100,0,0.5,0)
SliderKnob.BackgroundColor3 = WHITE
SliderKnob.BorderSizePixel = 0
SliderKnob.ZIndex = 8
SliderKnob.Parent = Slider

Instance.new("UICorner",SliderKnob).CornerRadius = UDim.new(1,0)
local sliding = false

local function SetTransparencyFromX(x)

    local width = Slider.AbsoluteSize.X
    if width <= 0 then return end

    local value = math.clamp(
        math.floor((x-Slider.AbsolutePosition.X)/width*100+0.5),
        1,100
    )

    Config.ChatTransparency = value

    SliderFill.Size = UDim2.new(value/100,0,1,0)
    SliderKnob.Position = UDim2.new(value/100,0,0.5,0)

    TransparencyValue.Text = tostring(value)

    ChatFrame.BackgroundTransparency = 1-value/100
end

Slider.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        sliding = true
        SetTransparencyFromX(input.Position.X)
    end
end)

UIS.InputChanged:Connect(function(input)

    if sliding and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        SetTransparencyFromX(input.Position.X)
    end
end)

UIS.InputEnded:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        sliding = false
    end
end)

--========================================================
-- ATIVAR / DESATIVAR CHAT
--========================================================

ChatToggle.Activated:Connect(function()

    Config.ChatEnabled = not Config.ChatEnabled

    ChatFrame.Visible = Config.ChatEnabled

    ChatToggle.Text = Config.ChatEnabled
        and "ATIVAR CHAT ADMIM: SIM"
        or "ATIVAR CHAT ADMIM: NÃO"
end)

--========================================================
-- SISTEMA CENTRAL DE COMANDOS
--========================================================

local Commands = {}

local function RegisterCommand(name,callback)
    Commands[string.lower(name)] = callback
end
local function ExecuteCommand(raw)

    local tag = Config.ChatTag

    if tag == "" or raw:sub(1,#tag) ~= tag then
        return
    end

    local command = string.lower(
        raw:sub(#tag+1):match("^%s*(.-)%s*$") or ""
    )

    if command == "" then return end

    local callback = Commands[command]

    if callback then
        callback()
    else
        warn("[ADMIM HUB] Comando desconhecido: "..command)
    end
end

RegisterCommand("menu",function()
    Menu.Visible = not Menu.Visible
end)
RegisterCommand("help",function()
    print("[ADMIM HUB] Comandos disponíveis: /menu, /help")
end)

local function SendChatCommand()

    local text = ChatInput.Text

    if text == "" then return end

    ExecuteCommand(text)

    ChatInput.Text = ""
    ChatInput:ReleaseFocus()
end

SendButton.Activated:Connect(SendChatCommand)

ChatInput.FocusLost:Connect(function(enterPressed)

    if enterPressed then
        SendChatCommand()
    end
end)
--========================================================
-- SALVAR OPCOES / REINICIAR
--========================================================

Section("FINALIZAÇÃO")

local SaveButton = NewButton("SALVAR OPÇÕES")

local ResetButton = NewButton("REINICIAR")

local SaveInfo = Instance.new("TextLabel")
SaveInfo.Size = UDim2.new(1,-5,0,28)
SaveInfo.BackgroundTransparency = 1
SaveInfo.Text = "As opções salvas ficam disponíveis nesta sessão."
SaveInfo.TextColor3 = GRAY
SaveInfo.TextSize = 9
SaveInfo.Font = Enum.Font.Gotham
SaveInfo.TextWrapped = true
SaveInfo.ZIndex = 5
SaveInfo.Parent = SettingsPage

local function CopyConfig(source)

    local result = {}

    for key,value in pairs(source) do
        result[key] = value
    end
return result
end

SaveButton.Activated:Connect(function()

    SavedConfig = CopyConfig(Config)

    SaveInfo.Text = "OPÇÕES SALVAS!"
    print("[ADMIM HUB] Configurações salvas na sessão.")
end)

local function ApplyConfig()

    Menu.Size = UDim2.fromOffset(Config.Width,Config.Height)

    Menu.BackgroundColor3 = Config.MenuColor

    MenuStroke.Color = Config.LineColor
    SidebarStroke.Color = Config.LineColor
    PageStroke.Color = Config.LineColor
    HeaderLine.BackgroundColor3 = Config.LineColor

    Title.TextColor3 = Config.TextColor
    Welcome.TextColor3 = Config.TextColor
    PlayerName.TextColor3 = Config.TextColor

    if Config.MenuMode == "NORMAL" then
Background.Image = ""
        Background.Visible = false
        Overlay.BackgroundTransparency = 0.15

    else

        Background.Image = "rbxassetid://"..Config.Image
        Background.Visible = true
        Overlay.BackgroundTransparency = 0.32
    end

    ChatFrame.Visible = Config.ChatEnabled
    ChatFrame.BackgroundTransparency = 1-Config.ChatTransparency/100

    ChatTagBox.Text = Config.ChatTag
    WidthBox.Text = tostring(Config.Width)
    HeightBox.Text = tostring(Config.Height)

    ChatToggle.Text = Config.ChatEnabled
        and "ATIVAR CHAT ADMIM: SIM"
        or "ATIVAR CHAT ADMIM: NÃO"
TransparencyValue.Text = tostring(Config.ChatTransparency)

    SliderFill.Size = UDim2.new(Config.ChatTransparency/100,0,1,0)
    SliderKnob.Position = UDim2.new(Config.ChatTransparency/100,0,0.5,0)
end

ResetButton.Activated:Connect(function()

    Config = CopyConfig(DEFAULTS)

    ApplyConfig()

    SaveInfo.Text = "CONFIGURAÇÕES REINICIADAS!"
end)
--========================================================
-- BOTAO FLUTUANTE
--========================================================

local OpenButton = Instance.new("ImageButton")
OpenButton.Name = "OpenHubButton"
OpenButton.Size = UDim2.fromOffset(40,40)
OpenButton.Position = UDim2.new(0,20,0.5,-20)
OpenButton.BackgroundColor3 = DARK
OpenButton.BorderSizePixel = 0
OpenButton.Image = OPEN_IMAGE
OpenButton.ScaleType = Enum.ScaleType.Crop
OpenButton.ZIndex = 10
OpenButton.Parent = GUI

Instance.new("UICorner",OpenButton).CornerRadius = UDim.new(1,0)

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Color = RED
OpenStroke.Thickness = 1.5
OpenStroke.Parent = OpenButton

MakeDraggable(OpenButton,OpenButton,function()
    Menu.Visible = not Menu.Visible
end)
--========================================================
-- INICIALIZACAO
--========================================================

ApplyConfig()

print("================================")
print("         ADMIM HUB V4")
print("  MENU + CONFIGURACOES + CHAT")
print("          CARREGADO!")
print("================================")
        end
