
--========================================================
--                    ADMIM HUB V4
--                 PROFESSIONAL EDITION
--========================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local HttpService = game:GetService("HttpService")
local TextChatService = game:GetService("TextChatService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--========================================================
-- CONFIGURAÇÕES
--========================================================

local DEFAULTS = {
    Width = 400,
    Height = 350,

    BackgroundImage = "rbxassetid://9668855945",
    UseImage = true,

    MenuColor = {15,15,18},
    LineColor = {75,75,80},
    TextColor = {245,245,245},

    OverlayTransparency = 0.32,
    PanelTransparency = 0.20,

    SearchTransparency = 0.08,
    SearchWhiteBorder = true,

    Prefix = "!",
    SearchPosition = {20,350}
}

local Settings = {}

local function ResetSettingsTable()
    for k,v in pairs(DEFAULTS) do
        if type(v) == "table" then
            Settings[k] = table.clone(v)
        else
            Settings[k] = v
        end
    end
end

ResetSettingsTable()

local SAVE_FILE = "ADMIM_HUB_V4_SETTINGS.json"

local function SaveSettings()

    local success = pcall(function()
        local data = HttpService:JSONEncode(Settings)
        writefile(SAVE_FILE,data)
    end)

    return success
end

local function LoadSettings()

    pcall(function()

        if isfile and readfile and isfile(SAVE_FILE) then

            local data = HttpService:JSONDecode(readfile(SAVE_FILE))

            for k,v in pairs(data) do
                if DEFAULTS[k] ~= nil then
                    Settings[k] = v
                end
            end
        end

    end)
end

LoadSettings()

--========================================================
-- CORES E UTILITÁRIOS
--========================================================

local WHITE = Color3.fromRGB(245,245,245)
local GRAY = Color3.fromRGB(155,155,160)
local DARK = Color3.fromRGB(15,15,18)
local RED = Color3.fromRGB(135,38,43)

local function ColorFromTable(t)
    return Color3.fromRGB(t[1],t[2],t[3])
end

local function ColorToTable(c)
    return {
        math.floor(c.R*255),
        math.floor(c.G*255),
        math.floor(c.B*255)
    }
end

local function Corner(object,radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,radius or 8)
    c.Parent = object
    return c
end

local function AddStroke(object,color,thickness,transparency)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.Parent = object
    return s
end

local function Label(parent,text,size,color,font)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextSize = size or 12
    l.TextColor3 = color or WHITE
    l.Font = font or Enum.Font.Gotham
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function Button(parent,text,size)
    local b = Instance.new("TextButton")
    b.Size = size or UDim2.new(1,0,0,32)
    b.BackgroundColor3 = Color3.fromRGB(28,28,33)
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 11
    b.Font = Enum.Font.GothamMedium
    b.AutoButtonColor = true
    b.Parent = parent
    Corner(b,7)
    return b
end

local function Frame(parent,size,position,color)
    local f = Instance.new("Frame")
    f.Size = size
    f.Position = position or UDim2.new()
    f.BackgroundColor3 = color or DARK
    f.BorderSizePixel = 0
    f.Parent = parent
    return f
end

--========================================================
-- INTERFACE
--========================================================

local Old = PlayerGui:FindFirstChild("ADMIM_HUB")
if Old then Old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "ADMIM_HUB"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = PlayerGui

--========================================================
-- MENU PRINCIPAL
--========================================================

local Menu = Frame(
    GUI,
    UDim2.fromOffset(Settings.Width,Settings.Height),
    UDim2.new(0.5,-Settings.Width/2,0.5,-Settings.Height/2),
    ColorFromTable(Settings.MenuColor)
)

Menu.Name = "MainMenu"
Menu.Visible = false
Menu.ClipsDescendants = true
Corner(Menu,12)

local MenuStroke = AddStroke(Menu,RED,1.5,0.2)

local Background = Instance.new("ImageLabel")
Background.Name = "Background"
Background.Size = UDim2.fromScale(1,1)
Background.BackgroundTransparency = 1
Background.Image = Settings.BackgroundImage
Background.ScaleType = Enum.ScaleType.Stretch
Background.Visible = Settings.UseImage
Background.ZIndex = 1
Background.Parent = Menu

local Overlay = Frame(
    Menu,
    UDim2.fromScale(1,1),
    nil,
    DARK
)
Overlay.Name = "Overlay"
Overlay.BackgroundTransparency = Settings.OverlayTransparency
Overlay.ZIndex = 2

--========================================================
-- MOVIMENTAÇÃO
--========================================================

local function MakeDraggable(object,handle,callback)

    local dragging = false
    local moved = false
    local startPosition
    local startInput
    local activeInput
    local dragType

    handle.InputBegan:Connect(function(input)

        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            moved = false
            startPosition = object.Position
            startInput = input.Position
            activeInput = input

            dragType = input.UserInputType == Enum.UserInputType.Touch
                and "Touch" or "Mouse"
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

        local delta = input.Position-startInput

        if delta.Magnitude > 4 then
            moved = true
        end

        if moved then
            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset+delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset+delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)

        if not dragging then return end

        local ended =
            (dragType == "Mouse" and
            input.UserInputType == Enum.UserInputType.MouseButton1)
            or
            (dragType == "Touch" and input == activeInput)

        if ended then

            if not moved and callback then
                callback()
            end

            dragging = false
            activeInput = nil
        end
    end)
end

--========================================================
-- CABEÇALHO
--========================================================

local Header = Frame(
    Menu,
    UDim2.new(1,-24,0,65),
    UDim2.fromOffset(12,0)
)

Header.BackgroundTransparency = 1
Header.ZIndex = 3

local Title = Label(
    Header,
    "A D M I M  H U B",
    17,
    ColorFromTable(Settings.TextColor),
    Enum.Font.GothamBold
)

Title.Position = UDim2.fromOffset(7,13)
Title.Size = UDim2.new(1,-50,0,27)
Title.ZIndex = 4

local Subtitle = Label(
    Header,
    "CONTROL PANEL  •  V4",
    9,
    GRAY
)

Subtitle.Position = UDim2.fromOffset(8,40)
Subtitle.Size = UDim2.new(1,-50,0,16)
Subtitle.ZIndex = 4

local CloseButton = Button(
    Header,
    "×",
    UDim2.fromOffset(30,30)
)

CloseButton.Position = UDim2.new(1,-34,0,12)
CloseButton.TextSize = 22
CloseButton.ZIndex = 5

local HeaderLine = Frame(
    Header,
    UDim2.new(1,-10,0,1),
    UDim2.new(0,5,1,-1),
    ColorFromTable(Settings.LineColor)
)

HeaderLine.BackgroundTransparency = 0.4
HeaderLine.ZIndex = 4

MakeDraggable(Menu,Header)

--========================================================
-- SIDEBAR
--========================================================

local Sidebar = Frame(
    Menu,
    UDim2.new(0,112,1,-82),
    UDim2.fromOffset(10,73),
    DARK
)

Sidebar.BackgroundTransparency = Settings.PanelTransparency
Sidebar.ZIndex = 3
Corner(Sidebar,9)

local SidebarStroke = AddStroke(
    Sidebar,
    ColorFromTable(Settings.LineColor),
    1,
    0.55
)

local PagesTitle = Label(
    Sidebar,
    "PÁGINAS",
    10,
    GRAY,
    Enum.Font.GothamBold
)

PagesTitle.Position = UDim2.fromOffset(9,9)
PagesTitle.Size = UDim2.new(1,-18,0,22)
PagesTitle.ZIndex = 4

local PageButtons = Frame(
    Sidebar,
    UDim2.new(1,-12,1,-43),
    UDim2.fromOffset(6,37)
)

PageButtons.BackgroundTransparency = 1
PageButtons.ZIndex = 4

local PageLayout = Instance.new("UIListLayout")
PageLayout.Padding = UDim.new(0,5)
PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
PageLayout.Parent = PageButtons

--========================================================
-- ÁREA DE PÁGINAS
--========================================================

local PageArea = Frame(
    Menu,
    UDim2.new(1,-134,1,-82),
    UDim2.fromOffset(132,73),
    DARK
)

PageArea.BackgroundTransparency = Settings.PanelTransparency
PageArea.ClipsDescendants = true
PageArea.ZIndex = 3
Corner(PageArea,9)

local PageStroke = AddStroke(
    PageArea,
    ColorFromTable(Settings.LineColor),
    1,
    0.55
)

--========================================================
-- SISTEMA DE PÁGINAS
--========================================================

local Pages = {}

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
    padding.PaddingBottom = UDim.new(0,10)
    padding.Parent = page

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0,7)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    Pages[name] = page
    return page
end

local HomePage = CreatePage("HomePage")
local SettingsPage = CreatePage("SettingsPage")
local ChatPage = CreatePage("ChatPage")

local function ShowPage(name)

    if not Pages[name] then return end

    for pageName,page in pairs(Pages) do
        page.Visible = pageName == name
    end

end

local function CreateNavigation(name,icon,page,order)

    local b = Button(
        PageButtons,
        icon.."   "..name,
        UDim2.new(1,0,0,30)
    )

    b.TextXAlignment = Enum.TextXAlignment.Left
    b.LayoutOrder = order
    b.BackgroundTransparency = 0.25
    b.ZIndex = 5

    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0,10)
    p.Parent = b

    b.Activated:Connect(function()
        ShowPage(page)
    end)

    return b
end

CreateNavigation("Início","⌂","HomePage",1)
CreateNavigation("Configurações","⚙","SettingsPage",2)
CreateNavigation("Chat ADMIM","⌘","ChatPage",3)

--========================================================
-- PÁGINA INICIAL
--========================================================

local Welcome = Label(
    HomePage,
    "BEM-VINDO AO ADMIM HUB!",
    14,
    ColorFromTable(Settings.TextColor),
    Enum.Font.GothamBold
)

Welcome.Size = UDim2.new(1,-5,0,25)
Welcome.LayoutOrder = 1

local PlayerWelcome = Label(
    HomePage,
    "Olá, "..Player.DisplayName.."!!!",
    11,
    GRAY,
    Enum.Font.GothamMedium
)

PlayerWelcome.Size = UDim2.new(1,-5,0,19)
PlayerWelcome.LayoutOrder = 2

local PlayerCard = Frame(
    HomePage,
    UDim2.new(1,-5,0,66),
    nil,
    Color3.fromRGB(25,25,29)
)

PlayerCard.BackgroundTransparency = 0.35
PlayerCard.LayoutOrder = 3
Corner(PlayerCard,8)

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.fromOffset(52,52)
Avatar.Position = UDim2.fromOffset(7,7)
Avatar.BackgroundColor3 = Color3.fromRGB(30,30,33)
Avatar.BorderSizePixel = 0
Avatar.ZIndex = 6
Avatar.Parent = PlayerCard
Corner(Avatar,8)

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

local PlayerName = Label(
    PlayerCard,
    Player.DisplayName,
    12,
    ColorFromTable(Settings.TextColor),
    Enum.Font.GothamBold
)

PlayerName.Position = UDim2.fromOffset(68,11)
PlayerName.Size = UDim2.new(1,-75,0,22)
PlayerName.ZIndex = 6

local Online = Label(
    PlayerCard,
    "●  ONLINE",
    10,
    Color3.fromRGB(75,205,125),
    Enum.Font.GothamBold
)

Online.Position = UDim2.fromOffset(68,34)
Online.Size = UDim2.new(1,-75,0,18)
Online.ZIndex = 6

local ServerTitle = Label(
    HomePage,
    "INFORMAÇÕES DO SERVIDOR",
    10,
    GRAY,
    Enum.Font.GothamBold
)

ServerTitle.Size = UDim2.new(1,-5,0,19)
ServerTitle.LayoutOrder = 4

local StatsContainer = Frame(
    HomePage,
    UDim2.new(1,-5,0,55),
    nil
)

StatsContainer.BackgroundTransparency = 1
StatsContainer.LayoutOrder = 5

local function CreateStat(name,order)

    local cell = Frame(
        StatsContainer,
        UDim2.new(1/3,0,1,0),
        UDim2.new((order-1)/3,0,0,0)
    )

    cell.BackgroundTransparency = 1

    local label = Label(cell,name,9,GRAY,Enum.Font.GothamBold)
    label.Position = UDim2.fromOffset(2,3)
    label.Size = UDim2.new(1,-10,0,16)

    local value = Label(
        cell,
        "--",
        17,
        ColorFromTable(Settings.TextColor),
        Enum.Font.GothamBold
    )

    value.Position = UDim2.fromOffset(2,20)
    value.Size = UDim2.new(1,-10,0,26)

    return value
end

local PlayerCount = CreateStat("JOGADORES",1)
local FPSValue = CreateStat("FPS",2)
local PingValue = CreateStat("PING",3)

for i=1,2 do

    local divider = Frame(
        StatsContainer,
        UDim2.new(0,1,0,39),
        UDim2.new(i/3,0,0,8),
        ColorFromTable(Settings.LineColor)
    )

    divider.BackgroundTransparency = 0.2
end

local function UpdatePlayers()
    PlayerCount.Text = tostring(#Players:GetPlayers())
end

Players.PlayerAdded:Connect(UpdatePlayers)
Players.PlayerRemoving:Connect(UpdatePlayers)
UpdatePlayers()

local Frames = 0
local Elapsed = 0

RunService.RenderStepped:Connect(function(dt)

    Frames += 1
    Elapsed += dt

    if Elapsed >= 0.5 then

        FPSValue.Text = tostring(
            math.floor(Frames/Elapsed+0.5)
        )

        Frames = 0
        Elapsed = 0
    end
end)

task.spawn(function()

    while GUI.Parent do

        local success,ping = pcall(function()
            return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)

        PingValue.Text =
            success and type(ping) == "number"
            and (tostring(math.floor(ping+0.5)).." ms")
            or "-- ms"

        task.wait(1)
    end
end)

--========================================================
-- BOTÃO FLUTUANTE
--========================================================

local OpenButton = Instance.new("ImageButton")
OpenButton.Name = "OpenHubButton"
OpenButton.Size = UDim2.fromOffset(40,40)
OpenButton.Position = UDim2.new(0,20,0.5,-20)
OpenButton.BackgroundColor3 = DARK
OpenButton.BorderSizePixel = 0
OpenButton.Image = "rbxassetid://15934136165"
OpenButton.ScaleType = Enum.ScaleType.Crop
OpenButton.ZIndex = 10
OpenButton.Parent = GUI

Corner(OpenButton,100)
local OpenStroke = AddStroke(OpenButton,RED,1.5,0)



-- =========================================
-- SISTEMA DE REGISTRO E EXECUÇÃO DE COMANDOS
-- =========================================

local CommandRegistry = {}
local ChatMessages = {}

-- Remove a barra inicial apenas para identificação interna
local function NormalizeCommandName(name)
    name = string.lower((name or ""):match("^%s*(.-)%s*$"))
    name = name:gsub("^/", "", 1)
    return name
end

local function AddCommand(name, description, callback)

    local key = NormalizeCommandName(name)

    CommandRegistry[key] = {
        Name = name,
        Description = description,
        Callback = callback
    }

end

local function Normalize(text)
    return string.lower((text or ""):match("^%s*(.-)%s*$"))
end

local function AddMessage(author, message)

    table.insert(ChatMessages, {
        Author = author,
        Message = tostring(message)
    })

    if #ChatMessages > 60 then
        table.remove(ChatMessages, 1)
    end

end

local function ExecuteCommand(raw, source)

    local text = Normalize(raw)

    if text == "" then
        return
    end

    local command = text:match("^([^%s]+)")

    if not command then
        return
    end

    -- Normaliza o nome para aceitar comandos com ou sem /
    local commandKey = NormalizeCommandName(command)

    local args = text:sub(#command + 1):match("^%s*(.*)$") or ""

    local entry = CommandRegistry[commandKey]

    if not entry then
        AddMessage("ADMIM", "Comando não encontrado: " .. command)
        return
    end

    local success, result = pcall(function()
        return entry.Callback(args, source)
    end)

    if success then

        if result then
            AddMessage("ADMIM", result)
        end

    else

        AddMessage("ADMIM", "Erro ao executar o comando.")
        warn("[ADMIM] " .. tostring(result))

    end

end


-- =========================================
-- PREFIXOS PERMITIDOS
-- =========================================

local ALLOWED_PREFIXES = {
    ["/"] = true,
    [";"] = true,
    [":"] = true,
    ["!"] = true,
    ["?"] = true,
    ["*"] = true
}


-- =========================================
-- COMANDOS DO CHAT DO SERVIDOR
-- =========================================

local function ProcessServerMessage(message)

    if type(message) ~= "string" then
        return
    end

    local prefix = Settings.Prefix

    if type(prefix) ~= "string" then
        return
    end

    if #prefix ~= 1 or not ALLOWED_PREFIXES[prefix] then
        return
    end

    if message:sub(1, 1) ~= prefix then
        return
    end

    -- Remove somente o prefixo selecionado
    local commandText = message:sub(2):match("^%s*(.-)%s*$")

    if commandText == "" then
        return
    end

    AddMessage("SERVIDOR", message)

    -- Não adiciona / ao comando público
    ExecuteCommand(commandText, "Server")

    RefreshChat()

end


-- =========================================
-- RECEBIMENTO PELO CHAT LEGACY
-- =========================================

pcall(function()

    Player.Chatted:Connect(function(message)
        ProcessServerMessage(message)
    end)

end)


-- =========================================
-- RECEBIMENTO PELO TEXTCHATSERVICE
-- =========================================

pcall(function()

    TextChatService.MessageReceived:Connect(function(message)

        if not message.TextSource then
            return
        end

        if message.TextSource.UserId ~= Player.UserId then
            return
        end

        ProcessServerMessage(message.Text)

    end)

end)


--========================================================
-- GALERIA DE IMAGENS
--========================================================

local MenuImages = {
    {Name="Sniper",ID="12613855053"},
    {Name="Soldado",ID="8870917009"},
    {Name="Forças Especiais",ID="12568249359"},
    {Name="Ghost Call of Duty",ID="110369378001988"},
    {Name="Morte",ID="15616544157"}
}

local function SelectImage(number)

    number = tonumber(number)

    local item = number and MenuImages[number]

    if not item then
        return "Imagem inválida. Escolha de 1 a 5."
    end

    Settings.BackgroundImage = "rbxassetid://"..item.ID
    Settings.UseImage = true

    Background.Image = Settings.BackgroundImage
    Background.Visible = true

    return "Imagem "..number.." selecionada: "..item.Name
end

--========================================================
-- COMANDOS DISPONÍVEIS
--========================================================

AddCommand("/abrir","Abrir o menu",function(args)

    if Normalize(args) == "menu" then
        Menu.Visible = true
        OpenButton.Visible = true
        return "Menu aberto."
    end

    return "Use: /abrir menu"
end)

AddCommand("/ocultar","Ocultar menu e botão",function(args)

    if Normalize(args) == "menu" then
        Menu.Visible = false
        OpenButton.Visible = false
        return "Menu ocultado. Use /abrir menu para restaurar."
    end

    return "Use: /ocultar menu"
end)

AddCommand("/imagem","Alterar imagem do menu",function(args)

    local number = Normalize(args):match("^menu%s+(%d+)$")

    if not number then
        return "Use: /imagem menu 1 até 5"
    end

    return SelectImage(number)
end)

--========================================================
-- CHAT ADMIM - INTERFACE
--========================================================

local ChatTitle = Label(
    ChatPage,
    "CHAT PRIVADO ADMIM",
    13,
    ColorFromTable(Settings.TextColor),
    Enum.Font.GothamBold
)

ChatTitle.Size = UDim2.new(1,-5,0,24)
ChatTitle.LayoutOrder = 1

local ChatSubtitle = Label(
    ChatPage,
    "Central de comandos do menu",
    10,
    GRAY
)

ChatSubtitle.Size = UDim2.new(1,-5,0,18)
ChatSubtitle.LayoutOrder = 2

local ChatLog = Frame(
    ChatPage,
    UDim2.new(1,-5,0,135),
    nil,
    Color3.fromRGB(10,10,13)
)

ChatLog.LayoutOrder = 3
ChatLog.ClipsDescendants = true
Corner(ChatLog,7)
AddStroke(ChatLog,ColorFromTable(Settings.LineColor),1,0.6)

local ChatScroll = Instance.new("ScrollingFrame")
ChatScroll.Size = UDim2.new(1,-10,1,-10)
ChatScroll.Position = UDim2.fromOffset(5,5)
ChatScroll.BackgroundTransparency = 1
ChatScroll.BorderSizePixel = 0
ChatScroll.ScrollBarThickness = 2
ChatScroll.CanvasSize = UDim2.fromOffset(0,0)
ChatScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
ChatScroll.Parent = ChatLog

local ChatLayout = Instance.new("UIListLayout")
ChatLayout.Padding = UDim.new(0,5)
ChatLayout.Parent = ChatScroll

local function RefreshChat()
  for _,child in ipairs(ChatScroll:GetChildren()) do
        if child:IsA("TextLabel") then
            child:Destroy()
        end
    end

    for _,item in ipairs(ChatMessages) do

        local line = Label(
            ChatScroll,
            item.Author..": "..item.Message,
            10,
            item.Author == "ADMIM" and
                Color3.fromRGB(205,205,215) or WHITE
        )

        line.Size = UDim2.new(1,-5,0,18)
        line.TextWrapped = true
    end

    task.defer(function()
        ChatScroll.CanvasPosition = Vector2.new(
            0,
            ChatScroll.AbsoluteCanvasSize.Y
        )
    end)
end
local ChatInput = Instance.new("TextBox")
ChatInput.Size = UDim2.new(1,-65,0,32)
ChatInput.BackgroundColor3 = Color3.fromRGB(25,25,30)
ChatInput.BorderSizePixel = 0
ChatInput.PlaceholderText = "Digite um comando..."
ChatInput.PlaceholderColor3 = GRAY
ChatInput.Text = ""
ChatInput.TextColor3 = WHITE
ChatInput.TextSize = 11
ChatInput.Font = Enum.Font.Gotham
ChatInput.ClearTextOnFocus = false
ChatInput.Parent = ChatPage
ChatInput.LayoutOrder = 4
Corner(ChatInput,7)

local SendButton = Button(
    ChatPage,
    "ENVIAR",
    UDim2.new(0,58,0,32)
)

SendButton.LayoutOrder = 5

local function SendChatCommand()

    local text = ChatInput.Text

    if text == "" then return end

    AddMessage("VOCÊ",text)
    ExecuteCommand(text,"Private")
    ChatInput.Text = ""
  RefreshChat()
end

SendButton.Activated:Connect(SendChatCommand)

ChatInput.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        SendChatCommand()
    end
end)

local CommandTitle = Label(
    ChatPage,
    "LISTA DE COMANDOS DISPONÍVEIS",
    10,
    GRAY,
    Enum.Font.GothamBold
)

CommandTitle.Size = UDim2.new(1,-5,0,20)
CommandTitle.LayoutOrder = 6

local CommandList = Frame(
    ChatPage,
    UDim2.new(1,-5,0,110),
    nil,
    Color3.fromRGB(20,20,24)
)

CommandList.LayoutOrder = 7
Corner(CommandList,7)
local CommandListLayout = Instance.new("UIListLayout")
CommandListLayout.Padding = UDim.new(0,4)
CommandListLayout.Parent = CommandList

local function RefreshCommandList()

    for _,child in ipairs(CommandList:GetChildren()) do
        if child:IsA("TextLabel") then
            child:Destroy()
        end
    end

    local names = {}

    for name in pairs(CommandRegistry) do
        table.insert(names,name)
    end

    table.sort(names)

    for _,name in ipairs(names) do

        local item = CommandRegistry[name]

        local line = Label(
            CommandList,
            item.Name.."   —   "..item.Description,
            10,
            WHITE
    )
    line.Size = UDim2.new(1,-12,0,19)
        line.Position = UDim2.fromOffset(6,0)
    end

    CommandList.Size = UDim2.new(
        1,-5,
        0,math.max(35,#names*23)
    )
end

RefreshCommandList()
AddMessage("ADMIM","Sistema de comandos iniciado.")
RefreshChat()

--========================================================
-- BARRA EXTERNA DE COMANDOS
--========================================================

local SearchBar = Frame(
    GUI,
    UDim2.fromOffset(270,34),
    UDim2.fromOffset(
        Settings.SearchPosition[1],
        Settings.SearchPosition[2]
    ),
    Color3.fromRGB(10,10,12)
)
SearchBar.Name = "ADMIM_CommandBar"
SearchBar.BackgroundTransparency = Settings.SearchTransparency
SearchBar.ZIndex = 20
Corner(SearchBar,7)

local SearchStroke = AddStroke(
    SearchBar,
    Settings.SearchWhiteBorder and WHITE or RED,
    1,
    0
)

local SearchInput = Instance.new("TextBox")
SearchInput.Size = UDim2.new(1,-14,1,0)
SearchInput.Position = UDim2.fromOffset(7,0)
SearchInput.BackgroundTransparency = 1
SearchInput.PlaceholderText = "Pesquisar ou executar comando..."
SearchInput.PlaceholderColor3 = GRAY
SearchInput.Text = ""
SearchInput.TextColor3 = WHITE
SearchInput.TextSize = 11
SearchInput.Font = Enum.Font.Gotham
SearchInput.ClearTextOnFocus = false
SearchInput.TextXAlignment = Enum.TextXAlignment.Left
SearchInput.ZIndex = 21
SearchInput.Parent = SearchBar

local function SubmitSearch()
  local text = SearchInput.Text

    if text == "" then return end

    AddMessage("VOCÊ",text)
    ExecuteCommand(text,"Search")
    SearchInput.Text = ""
    RefreshChat()
end

SearchInput.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        SubmitSearch()
    end
end)

MakeDraggable(SearchBar,SearchBar)


-- =========================================
-- CHAT DO SERVIDOR COM PREFIXO PERSONALIZADO
-- =========================================

local ALLOWED_PREFIXES = {
    ["/"] = true,
    [";"] = true,
    [":"] = true,
    ["!"] = true,
    ["?"] = true,
    ["*"] = true
}

local function ProcessServerMessage(message)

    if type(message) ~= "string" then
        return
    end

    -- Obtém o único prefixo selecionado nas configurações
    local prefix = Settings.Prefix

    if type(prefix) ~= "string" then
        return
    end

    -- Valida o prefixo
    if #prefix ~= 1 or not ALLOWED_PREFIXES[prefix] then
        return
    end

    -- Verifica se a mensagem começa com o prefixo escolhido
    if message:sub(1, 1) ~= prefix then
        return
    end

    -- Remove somente o prefixo escolhido
    local commandText = message:sub(2):match("^%s*(.-)%s*$")

    if not commandText or commandText == "" then
        return
    end

    -- Registra a mensagem recebida
    AddMessage("SERVIDOR", message)

    -- Executa sem adicionar uma barra /
    ExecuteCommand(commandText, "Server")

    RefreshChat()

end


-- =========================================
-- RECEBIMENTO PELO CHAT LEGACY
-- =========================================

pcall(function()

    Player.Chatted:Connect(function(message)
        ProcessServerMessage(message)
    end)

end)


-- =========================================
-- RECEBIMENTO PELO TEXTCHATSERVICE
-- =========================================

pcall(function()

    TextChatService.MessageReceived:Connect(function(message)

        if not message.TextSource then
            return
        end

        -- Aceita somente mensagens enviadas pelo próprio jogador
        if message.TextSource.UserId ~= Player.UserId then
            return
        end

        ProcessServerMessage(message.Text)

    end)

end)


--========================================================
-- PÁGINA DE CONFIGURAÇÕES
--========================================================

local SettingsTitle = Label(
    SettingsPage,
    "PERSONALIZAÇÃO",
    14,
    ColorFromTable(Settings.TextColor),
    Enum.Font.GothamBold
)

SettingsTitle.Size = UDim2.new(1,-5,0,25)
SettingsTitle.LayoutOrder = 1

local function Section(text,order)

    local l = Label(
        SettingsPage,
        text,
        10,
        GRAY,
        Enum.Font.GothamBold
    )

    l.Size = UDim2.new(1,-5,0,20)
    l.LayoutOrder = order

    return l
end

--========================================================
-- RÉGUAS DE TAMANHO
--========================================================

local function CreateSlider(parent,title,minValue,maxValue,initial,callback)

    local holder = Frame(
        parent,
        UDim2.new(1,-5,0,52),
        nil,
        Color3.fromRGB(24,24,29)
    )

    Corner(holder,7)

    local titleLabel = Label(
        holder,
        title,
        10,
        WHITE,
        Enum.Font.GothamMedium
  )
  titleLabel.Position = UDim2.fromOffset(8,5)
    titleLabel.Size = UDim2.new(0.75,0,0,17)

    local valueLabel = Label(
        holder,
        tostring(initial),
        10,
        WHITE,
        Enum.Font.GothamBold
    )

    valueLabel.Position = UDim2.new(1,-45,0,5)
    valueLabel.Size = UDim2.fromOffset(37,17)
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right

    local track = Frame(
        holder,
        UDim2.new(1,-20,0,5),
        UDim2.fromOffset(10,36),
        Color3.fromRGB(55,55,62)
    )

    Corner(track,5)

    local fill = Frame(
        track,
        UDim2.new(0,0,1,0),
        nil,
        RED
  )
  Corner(fill,5)

    local knob = Instance.new("TextButton")
    knob.Size = UDim2.fromOffset(15,15)
    knob.AnchorPoint = Vector2.new(0.5,0.5)
    knob.Position = UDim2.new(0,0,0.5,0)
    knob.BackgroundColor3 = WHITE
    knob.Text = ""
    knob.Parent = track
    Corner(knob,20)

    local value = math.clamp(initial,minValue,maxValue)
    local dragging = false

    local function Update(x)

        local relative = math.clamp(
            (x-track.AbsolutePosition.X)/track.AbsoluteSize.X,
            0,
            1
        )

        value = math.floor(
            minValue+(maxValue-minValue)*relative+0.5
        )

        local percent = (value-minValue)/(maxValue-minValue)
    fill.Size = UDim2.new(percent,0,1,0)
        knob.Position = UDim2.new(percent,0,0.5,0)
        valueLabel.Text = tostring(value)

        callback(value)
    end

    local function Begin(input)

        dragging = true
        Update(input.Position.X)
    end

    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            Begin(input)
        end
    end)

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            Begin(input)
        end
    end)
  UIS.InputChanged:Connect(function(input)

        if not dragging then return end

        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
            Update(input.Position.X)
        end
    end)

    UIS.InputEnded:Connect(function(input)

        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    local percent = (value-minValue)/(maxValue-minValue)
    fill.Size = UDim2.new(percent,0,1,0)
    knob.Position = UDim2.new(percent,0,0.5,0)

    return holder
end
Section("DIMENSÕES DO MENU",2)

CreateSlider(
    SettingsPage,
    "Largura do menu (px)",
    50,400,Settings.Width,
    function(value)
        Settings.Width = value
        Menu.Size = UDim2.fromOffset(value,Settings.Height)
    end
).LayoutOrder = 3

CreateSlider(
    SettingsPage,
    "Altura do menu (px)",
    50,400,Settings.Height,
    function(value)
        Settings.Height = value
        Menu.Size = UDim2.fromOffset(Settings.Width,value)
    end
).LayoutOrder = 4

--========================================================
-- IMAGENS E MODO NORMAL
--========================================================

Section("IMAGENS E FUNDO",5)
local NormalButton = Button(
    SettingsPage,
    "MENU NORMAL  •  SEM IMAGEM",
    UDim2.new(1,-5,0,34)
)

NormalButton.LayoutOrder = 6

NormalButton.Activated:Connect(function()

    Settings.UseImage = false
    Background.Visible = false
end)

local ImageButton = Button(
    SettingsPage,
    "ATIVAR IMAGEM DE FUNDO",
    UDim2.new(1,-5,0,34)
)

ImageButton.LayoutOrder = 7

ImageButton.Activated:Connect(function()

    Settings.UseImage = true
    Background.Visible = true
end)

local GalleryButton = Button(
    SettingsPage,
    "ABRIR GALERIA DE IMAGENS",
    UDim2.new(1,-5,0,34)
)
GalleryButton.LayoutOrder = 8

--========================================================
-- JANELA DA GALERIA
--========================================================

local Gallery = Frame(
    GUI,
    UDim2.fromOffset(270,260),
    UDim2.new(0.5,-135,0.5,-130),
    Color3.fromRGB(17,17,21)
)

Gallery.Name = "ImageGallery"
Gallery.Visible = false
Gallery.ZIndex = 40
Corner(Gallery,10)
AddStroke(Gallery,RED,1.5,0.1)

local GalleryHeader = Frame(
    Gallery,
    UDim2.new(1,0,0,40),
    nil,
    Color3.fromRGB(25,25,30)
)

GalleryHeader.ZIndex = 41
Corner(GalleryHeader,8)

local GalleryTitle = Label(
    GalleryHeader,
  "GALERIA DE IMAGENS",
    11,
    WHITE,
    Enum.Font.GothamBold
)

GalleryTitle.Position = UDim2.fromOffset(12,0)
GalleryTitle.Size = UDim2.new(1,-50,1,0)
GalleryTitle.ZIndex = 42

local GalleryClose = Button(
    GalleryHeader,
    "×",
    UDim2.fromOffset(28,28)
)

GalleryClose.Position = UDim2.new(1,-33,0,6)
GalleryClose.ZIndex = 42

GalleryClose.Activated:Connect(function()
    Gallery.Visible = false
end)

local GalleryScroll = Instance.new("ScrollingFrame")
GalleryScroll.Size = UDim2.new(1,-16,1,-52)
GalleryScroll.Position = UDim2.fromOffset(8,46)
GalleryScroll.BackgroundTransparency = 1
GalleryScroll.BorderSizePixel = 0
GalleryScroll.ScrollBarThickness = 3
GalleryScroll.CanvasSize = UDim2.fromOffset(0,0)
GalleryScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
GalleryScroll.Parent = Gallery
GalleryScroll.ZIndex = 41

local GalleryLayout = Instance.new("UIListLayout")
GalleryLayout.Padding = UDim.new(0,6)
GalleryLayout.Parent = GalleryScroll

for index,item in ipairs(MenuImages) do

    local b = Button(
        GalleryScroll,
        tostring(index).."   •   "..item.Name,
        UDim2.new(1,-5,0,34)
    )

    b.ZIndex = 42

    b.Activated:Connect(function()

        AddMessage("ADMIM",SelectImage(index))
        RefreshChat()
        Gallery.Visible = false
    end)
end
GalleryButton.Activated:Connect(function()
    Gallery.Visible = true
end)

MakeDraggable(Gallery,GalleryHeader)

--========================================================
-- SELEÇÃO DE CORES PROFISSIONAL
--========================================================

Section("PERSONALIZAÇÃO DE CORES",9)

local ColorTargets = {
    {
        Name="COR MENU",
        Key="MenuColor",
        Apply=function(color)
            Menu.BackgroundColor3 = color
        end
    },
    {
        Name="COR DAS LINHAS",
        Key="LineColor",
        Apply=function(color)
            MenuStroke.Color = color
            HeaderLine.BackgroundColor3 = color
      SidebarStroke.Color = color
            PageStroke.Color = color
        end
    },
    {
        Name="COR DAS LETRAS",
        Key="TextColor",
        Apply=function(color)
            Title.TextColor3 = color
            Welcome.TextColor3 = color
            SettingsTitle.TextColor3 = color
        end
    }
}

local function CreateColorPicker(target,order)

    local currentColor = ColorFromTable(Settings[target.Key])
    local h,s,v = currentColor:ToHSV()

    local holder = Frame(
        SettingsPage,
        UDim2.new(1,-5,0,165),
        nil,
        Color3.fromRGB(23,23,28)
    )

    holder.LayoutOrder = order
  Corner(holder,8)

    local name = Label(
        holder,
        target.Name,
        10,
        WHITE,
        Enum.Font.GothamBold
    )

    name.Position = UDim2.fromOffset(9,7)
    name.Size = UDim2.new(1,-55,0,20)

    local preview = Frame(
        holder,
        UDim2.fromOffset(28,20),
        UDim2.new(1,-37,0,7),
        currentColor
    )

    Corner(preview,5)

    local picker = Frame(
        holder,
        UDim2.new(1,-18,0,90),
        UDim2.fromOffset(9,32),
        Color3.fromHSV(h,1,1)
    )

    picker.ClipsDescendants = true
    Corner(picker,5)
  local whiteGradient = Instance.new("Frame")
    whiteGradient.Size = UDim2.fromScale(1,1)
    whiteGradient.BackgroundColor3 = WHITE
    whiteGradient.Parent = picker

    local whiteGrad = Instance.new("UIGradient")
    whiteGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0,0),
        NumberSequenceKeypoint.new(1,1)
    })
    whiteGrad.Parent = whiteGradient

    local blackGradient = Instance.new("Frame")
    blackGradient.Size = UDim2.fromScale(1,1)
    blackGradient.BackgroundColor3 = Color3.new(0,0,0)
    blackGradient.Parent = picker

    local blackGrad = Instance.new("UIGradient")
    blackGrad.Rotation = 90
    blackGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0,1),
        NumberSequenceKeypoint.new(1,0)
    })
  blackGrad.Parent = blackGradient

    local selection = Instance.new("Frame")
    selection.Size = UDim2.fromOffset(12,12)
    selection.AnchorPoint = Vector2.new(0.5,0.5)
    selection.BackgroundTransparency = 1
    selection.Parent = picker

    Corner(selection,20)
    AddStroke(selection,WHITE,2,0)

    local hueTrack = Frame(
        holder,
        UDim2.new(1,-18,0,9),
        UDim2.fromOffset(9,130)
    )

    Corner(hueTrack,5)

    local hueGradient = Instance.new("UIGradient")
    hueGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromHSV(0,1,1)),
        ColorSequenceKeypoint.new(0.17,Color3.fromHSV(0.17,1,1)),
        ColorSequenceKeypoint.new(0.33,Color3.fromHSV(0.33,1,1)),
        ColorSequenceKeypoint.new(0.5,Color3.fromHSV(0.5,1,1)),
        ColorSequenceKeypoint.new(0.67,Color3.fromHSV(0.67,1,1)),
        ColorSequenceKeypoint.new(0.83,Color3.fromHSV(0.83,1,1)),
        ColorSequenceKeypoint.new(1,Color3.fromHSV(1,1,1))
    })
    hueGradient.Parent = hueTrack

    local hueKnob = Instance.new("Frame")
    hueKnob.Size = UDim2.fromOffset(5,13)
    hueKnob.AnchorPoint = Vector2.new(0.5,0.5)
    hueKnob.BackgroundColor3 = WHITE
    hueKnob.Parent = hueTrack
    Corner(hueKnob,3)

    local function ApplyColor()

        currentColor = Color3.fromHSV(h,s,v)
    preview.BackgroundColor3 = currentColor
        picker.BackgroundColor3 = Color3.fromHSV(h,1,1)

        selection.Position = UDim2.new(s,0,1-v,0)
        hueKnob.Position = UDim2.new(h,0,0.5,0)

        Settings[target.Key] = ColorToTable(currentColor)
        target.Apply(currentColor)
    end

    local draggingSV = false
    local draggingHue = false

    local function UpdateSV(input)

        s = math.clamp(
            (input.Position.X-picker.AbsolutePosition.X)/
            picker.AbsoluteSize.X,0,1
        )

        v = 1-math.clamp(
            (input.Position.Y-picker.AbsolutePosition.Y)/
            picker.AbsoluteSize.Y,0,1
    )
    ApplyColor()
    end

    local function UpdateHue(input)

        h = math.clamp(
            (input.Position.X-hueTrack.AbsolutePosition.X)/
            hueTrack.AbsoluteSize.X,0,1
        )

        ApplyColor()
    end

    picker.InputBegan:Connect(function(input)

        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            draggingSV = true
            UpdateSV(input)
        end
    end)

    hueTrack.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            draggingHue = true
            UpdateHue(input)
        end
    end)

    UIS.InputChanged:Connect(function(input)

        if not (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then return end

        if draggingSV then
            UpdateSV(input)
        elseif draggingHue then
            UpdateHue(input)
        end
    end)

    UIS.InputEnded:Connect(function(input)

        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        draggingSV = false
            draggingHue = false
        end
    end)

    ApplyColor()
end

CreateColorPicker(ColorTargets[1],10)
CreateColorPicker(ColorTargets[2],11)
CreateColorPicker(ColorTargets[3],12)

--========================================================
-- TRANSPARÊNCIA DO MENU
--========================================================

Section("TRANSPARÊNCIA",13)

CreateSlider(
    SettingsPage,
    "Transparência do fundo",
    0,100,
    math.floor(Settings.OverlayTransparency*100),
    function(value)
        Settings.OverlayTransparency = value/100
        Overlay.BackgroundTransparency = value/100
    end
).LayoutOrder = 14
CreateSlider(
    SettingsPage,
    "Transparência dos painéis",
    0,100,
    math.floor(Settings.PanelTransparency*100),
    function(value)
        Settings.PanelTransparency = value/100
        Sidebar.BackgroundTransparency = value/100
        PageArea.BackgroundTransparency = value/100
    end
).LayoutOrder = 15

--========================================================
-- CONFIGURAÇÕES DA BARRA DE COMANDOS
--========================================================

Section("BARRA DE COMANDOS",16)

local function RefreshSearchTransparency()
    SearchBar.BackgroundTransparency = Settings.SearchTransparency
end

local SearchRow = Frame(
    SettingsPage,
    UDim2.new(1,-5,0,36),
  nil,
    Color3.fromRGB(23,23,28)
)

SearchRow.LayoutOrder = 17
Corner(SearchRow,7)

local SearchRowTitle = Label(
    SearchRow,
    "TRANSPARÊNCIA DA BARRA",
    9,
    WHITE,
    Enum.Font.GothamBold
)

SearchRowTitle.Position = UDim2.fromOffset(8,0)
SearchRowTitle.Size = UDim2.new(1,-110,1,0)

local SearchMinus = Button(
    SearchRow,
    "−",
    UDim2.fromOffset(30,26)
)

SearchMinus.Position = UDim2.new(1,-70,0,5)

local SearchPlus = Button(
    SearchRow,
    "+",
    UDim2.fromOffset(30,26)
)
SearchPlus.Position = UDim2.new(1,-36,0,5)

SearchMinus.Activated:Connect(function()

    Settings.SearchTransparency = math.clamp(
        Settings.SearchTransparency-0.05,0,1
    )

    RefreshSearchTransparency()
end)

SearchPlus.Activated:Connect(function()

    Settings.SearchTransparency = math.clamp(
        Settings.SearchTransparency+0.05,0,1
    )

    RefreshSearchTransparency()
end)

local BorderButton = Button(
    SettingsPage,
    "BORDAS BRANCAS: ATIVADAS",
    UDim2.new(1,-5,0,32)
)

BorderButton.LayoutOrder = 18

local function RefreshBorder()
  SearchStroke.Color = Settings.SearchWhiteBorder and WHITE or RED

    BorderButton.Text = Settings.SearchWhiteBorder
        and "BORDAS BRANCAS: ATIVADAS"
        or "BORDAS BRANCAS: DESATIVADAS"
end

RefreshBorder()

BorderButton.Activated:Connect(function()

    Settings.SearchWhiteBorder = not Settings.SearchWhiteBorder
    RefreshBorder()
end)

--========================================================
-- PREFIXO DO CHAT DO SERVIDOR
--========================================================

Section("PREFIXO DOS COMANDOS",19)

local PrefixButton = Button(
    SettingsPage,
    "SELECIONE O PREFIXO  •  "..Settings.Prefix,
    UDim2.new(1,-5,0,34)
)
PrefixButton.LayoutOrder = 20

PrefixButton.Activated:Connect(function()

    local popup = Frame(
        GUI,
        UDim2.fromOffset(230,115),
        UDim2.new(0.5,-115,0.5,-57),
        Color3.fromRGB(20,20,25)
    )

    popup.ZIndex = 60
    Corner(popup,9)
    AddStroke(popup,RED,1.5,0)

    local title = Label(
        popup,
        "PERSONALIZAR PREFIXO",
        10,
        WHITE,
        Enum.Font.GothamBold
    )

    title.Position = UDim2.fromOffset(10,8)
    title.Size = UDim2.new(1,-20,0,20)
    title.ZIndex = 61

    local input = Instance.new("TextBox")
    input.Size = UDim2.new(1,-20,0,30)
    input.Position = UDim2.fromOffset(10,34)
    input.BackgroundColor3 = Color3.fromRGB(35,35,40)
    input.BorderSizePixel = 0
    input.Text = Settings.Prefix
    input.TextColor3 = WHITE
    input.PlaceholderText = "Exemplo: !"
    input.TextSize = 12
    input.Font = Enum.Font.Gotham
    input.ClearTextOnFocus = false
    input.ZIndex = 61
    input.Parent = popup
    Corner(input,6)

    local save = Button(
        popup,
        "APLICAR",
        UDim2.new(1,-20,0,27)
    )

    save.Position = UDim2.fromOffset(10,76)
    save.ZIndex = 61

    save.Activated:Connect(function()

        local prefix = input.Text

        if prefix ~= "" and #prefix <= 5 then

            Settings.Prefix = prefix
            PrefixButton.Text = "SELECIONE O PREFIXO  •  "..prefix

        end
        popup:Destroy()
    end)
end)

--========================================================
-- SALVAR E RESETAR
--========================================================

Section("GERENCIAMENTO DAS CONFIGURAÇÕES",21)

local SaveButton = Button(
    SettingsPage,
    "SALVAR CONFIGURAÇÕES",
    UDim2.new(1,-5,0,36)
)

SaveButton.LayoutOrder = 22
SaveButton.BackgroundColor3 = Color3.fromRGB(30,105,70)

SaveButton.Activated:Connect(function()

    Settings.SearchPosition = {
        SearchBar.Position.X.Offset,
        SearchBar.Position.Y.Offset
    }

    Settings.MenuPosition = {
        Menu.Position.X.Offset,
        Menu.Position.Y.Offset
    }
    if SaveSettings() then
        SaveButton.Text = "CONFIGURAÇÕES SALVAS!"
    else
        SaveButton.Text = "SALVAS NESTA SESSÃO"
    end

    task.delay(2,function()
        if SaveButton.Parent then
            SaveButton.Text = "SALVAR CONFIGURAÇÕES"
        end
    end)
end)

local ResetButton = Button(
    SettingsPage,
    "RESETAR CONFIGURAÇÕES",
    UDim2.new(1,-5,0,36)
)

ResetButton.LayoutOrder = 23
ResetButton.BackgroundColor3 = Color3.fromRGB(115,35,40)

ResetButton.Activated:Connect(function()

    ResetSettingsTable()

    Menu.Size = UDim2.fromOffset(Settings.Width,Settings.Height)
    Menu.BackgroundColor3 = ColorFromTable(Settings.MenuColor)
    Background.Image = Settings.BackgroundImage
    Background.Visible = Settings.UseImage

    Overlay.BackgroundTransparency = Settings.OverlayTransparency
    Sidebar.BackgroundTransparency = Settings.PanelTransparency
    PageArea.BackgroundTransparency = Settings.PanelTransparency

    MenuStroke.Color = RED
    HeaderLine.BackgroundColor3 = ColorFromTable(Settings.LineColor)
    SidebarStroke.Color = ColorFromTable(Settings.LineColor)
    PageStroke.Color = ColorFromTable(Settings.LineColor)

    Title.TextColor3 = ColorFromTable(Settings.TextColor)
    Welcome.TextColor3 = ColorFromTable(Settings.TextColor)
    SettingsTitle.TextColor3 = ColorFromTable(Settings.TextColor)

    SearchBar.BackgroundTransparency = Settings.SearchTransparency
    SearchBar.Position = UDim2.fromOffset(
        Settings.SearchPosition[1],
        Settings.SearchPosition[2]
    )
    SearchStroke.Color = WHITE

    PrefixButton.Text = "SELECIONE O PREFIXO  •  "..Settings.Prefix

    for _,child in ipairs(SettingsPage:GetChildren()) do
        if child:IsA("Frame") then
            -- Os controles visuais serão atualizados ao reiniciar.
        end
    end

    pcall(function()
        if isfile and delfile and isfile(SAVE_FILE) then
            delfile(SAVE_FILE)
        end
    end)

    ResetButton.Text = "CONFIGURAÇÕES RESTAURADAS!"

    task.delay(2,function()
        if ResetButton.Parent then
            ResetButton.Text = "RESETAR CONFIGURAÇÕES"
        end
    end)
end)
--========================================================
-- AÇÕES DO MENU
--========================================================

CloseButton.Activated:Connect(function()
    Menu.Visible = false
end)

MakeDraggable(OpenButton,OpenButton,function()
    Menu.Visible = not Menu.Visible
end)

--========================================================
-- INICIALIZAÇÃO
--========================================================

ShowPage("HomePage")

Menu.Visible = false
OpenButton.Visible = true
SearchBar.Visible = true

AddMessage("ADMIM","ADMIM HUB V4 carregado.")
AddMessage("ADMIM","Digite /abrir menu para abrir o painel.")
RefreshChat()

print("================================")
print("          ADMIM HUB V4")
print("     PROFESSIONAL EDITION")
print("          CARREGADO")
print("================================")

  
  
