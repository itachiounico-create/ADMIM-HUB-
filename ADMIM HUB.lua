
--[[
    ADMIM HUB - TESTE
    Interface independente
    Menu + Configurações + Comandos
]]

-- =========================================
-- SERVIÇOS
-- =========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local TextChatService = game:GetService("TextChatService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- =========================================
-- CONFIGURAÇÕES PADRÃO
-- =========================================

local Defaults = {
    Width = 360,
    Height = 300,

    MenuColor = Color3.fromRGB(25, 25, 29),
    LineColor = Color3.fromRGB(75, 75, 85),
    TextColor = Color3.fromRGB(245, 245, 245),

    BackgroundTransparency = 0,
    PanelTransparency = 0.12,

    Prefix = "!",

    Image = nil
}

local Settings = table.clone(Defaults)

local Images = {
    {Name = "1. Sniper", ID = "12613855053"},
    {Name = "2. Soldado", ID = "8870917009"},
    {Name = "3. Forças Especiais", ID = "12568249359"},
    {Name = "4. Ghost Call of Duty", ID = "110369378001988"},
    {Name = "5. Morte", ID = "15616544157"}
}

local Prefixes = {"/", ";", ":", "!", "?", "*"}

-- =========================================
-- LIMPEZA
-- =========================================

local Old = PlayerGui:FindFirstChild("ADMIM_TESTE")

if Old then
    Old:Destroy()
end

-- =========================================
-- FUNÇÕES VISUAIS
-- =========================================

local function Create(class, props, parent)
    local obj = Instance.new(class)

    for key, value in pairs(props or {}) do
        obj[key] = value
    end

    obj.Parent = parent
    return obj
end

local function Corner(parent, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius or 7)
    }, parent)
end

local function Stroke(parent, color, transparency)
    return Create("UIStroke", {
        Color = color or Settings.LineColor,
        Transparency = transparency or 0,
        Thickness = 1
    }, parent)
end

local function Label(parent, text, size, position, dimensions)
    return Create("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Settings.TextColor,
        TextSize = size or 13,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        Position = position,
        Size = dimensions,
        TextWrapped = true
    }, parent)
end

local function Button(parent, text, position, dimensions, callback)
    local button = Create("TextButton", {
        Text = text,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        TextColor3 = Settings.TextColor,
        BackgroundColor3 = Settings.MenuColor:Lerp(Color3.new(1,1,1), 0.09),
        Position = position,
        Size = dimensions,
        AutoButtonColor = true
    }, parent)

    Corner(button, 6)
    Stroke(button)

    button.MouseButton1Click:Connect(callback)

    return button
end

-- =========================================
-- INTERFACE
-- =========================================

local Screen = Create("ScreenGui", {
    Name = "ADMIM_TESTE",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

local Menu = Create("Frame", {
    Name = "MainMenu",
    Size = UDim2.fromOffset(Settings.Width, Settings.Height),
    Position = UDim2.new(0.5, -Settings.Width/2, 0.5, -Settings.Height/2),
    BackgroundColor3 = Settings.MenuColor,
    BackgroundTransparency = Settings.BackgroundTransparency,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, Screen)

Corner(Menu, 10)
Stroke(Menu)

local MenuScale = Create("UIScale", {
    Scale = 1
}, Menu)

-- =========================================
-- BOTÃO FLUTUANTE
-- =========================================

local Floating = Create("TextButton", {
    Name = "FloatingButton",
    Text = "A",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 19,
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(30, 30, 35),
    Size = UDim2.fromOffset(46,46),
    Position = UDim2.new(0, 20, 0.5, -23)
}, Screen)

Corner(Floating, 50)
Stroke(Floating)

-- =========================================
-- ARRASTAR JANELAS
-- =========================================

local function MakeDraggable(object, handle)
    local dragging = false
    local dragStart
    local startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            dragStart = input.Position
            startPosition = object.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if not dragging then return end

        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

            local delta = input.Position - dragStart

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

-- =========================================
-- CABEÇALHO
-- =========================================

local Header = Create("Frame", {
    Size = UDim2.new(1,0,0,38),
    BackgroundColor3 = Settings.MenuColor:Lerp(Color3.new(1,1,1),0.06),
    BackgroundTransparency = Settings.PanelTransparency,
    BorderSizePixel = 0
}, Menu)

local HeaderTitle = Label(
    Header,
    "ADMIM HUB",
    14,
    UDim2.fromOffset(12,0),
    UDim2.new(1,-65,1,0)
)

HeaderTitle.Font = Enum.Font.GothamBold

local CloseButton = Button(
    Header,
    "×",
    UDim2.new(1,-34,0,5),
    UDim2.fromOffset(27,27),
    function()
        Menu.Visible = false
        Floating.Visible = true
    end
)

MakeDraggable(Menu, Header)

-- =========================================
-- ÁREA PRINCIPAL
-- =========================================

local Sidebar = Create("Frame", {
    Position = UDim2.fromOffset(0,38),
    Size = UDim2.new(0,105,1,-38),
    BackgroundColor3 = Settings.MenuColor,
    BackgroundTransparency = Settings.PanelTransparency,
    BorderSizePixel = 0
}, Menu)

local Content = Create("Frame", {
    Position = UDim2.fromOffset(111,44),
    Size = UDim2.new(1,-119,1,-52),
    BackgroundTransparency = 1,
    ClipsDescendants = true
}, Menu)

local HomePage = Create("Frame", {
    Size = UDim2.fromScale(1,1),
    BackgroundTransparency = 1
}, Content)

local SettingsPage = Create("ScrollingFrame", {
    Size = UDim2.fromScale(1,1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.fromOffset(0,850)
}, Content)

local ChatPage = Create("Frame", {
    Size = UDim2.fromScale(1,1),
    BackgroundTransparency = 1,
    Visible = false
}, Content)

-- =========================================
-- NAVEGAÇÃO
-- =========================================

local function ShowPage(page)
    HomePage.Visible = page == "Home"
    SettingsPage.Visible = page == "Settings"
    ChatPage.Visible = page == "Chat"
end

Button(
    Sidebar,
    "Início",
    UDim2.fromOffset(7,12),
    UDim2.new(1,-14,0,32),
    function()
        ShowPage("Home")
    end
)

Button(
    Sidebar,
    "Configurações",
    UDim2.fromOffset(7,50),
    UDim2.new(1,-14,0,32),
    function()
        ShowPage("Settings")
    end
)

Button(
    Sidebar,
    "Chat ADMIM",
    UDim2.fromOffset(7,88),
    UDim2.new(1,-14,0,32),
    function()
        ShowPage("Chat")
    end
)

-- =========================================
-- PÁGINA INICIAL
-- =========================================

Label(
    HomePage,
    "Bem-vindo ao ADMIM HUB",
    16,
    UDim2.fromOffset(8,10),
    UDim2.new(1,-16,0,30)
)

Label(
    HomePage,
    "Menu de teste e configurações.",
    12,
    UDim2.fromOffset(8,43),
    UDim2.new(1,-16,0,25)
)

-- =========================================
-- REDIMENSIONAMENTO REAL
-- =========================================

local function UpdateSize()
    Menu.Size = UDim2.fromOffset(
        Settings.Width,
        Settings.Height
    )

    local scale = math.min(
        Settings.Width / 360,
        Settings.Height / 300
    )

    MenuScale.Scale = math.clamp(scale, 0.65, 1.35)
end

local function CreateSlider(parent, title, y, minValue, maxValue, initial, callback)

    Label(
        parent,
        title,
        12,
        UDim2.fromOffset(5,y),
        UDim2.new(0.65,0,0,22)
    )

    local valueLabel = Label(
        parent,
        tostring(initial),
        11,
        UDim2.new(1,-55,0,y),
        UDim2.fromOffset(48,22)
    )

    valueLabel.TextXAlignment = Enum.TextXAlignment.Right

    local track = Create("Frame", {
        Position = UDim2.fromOffset(7,y+27),
        Size = UDim2.new(1,-20,0,5),
        BackgroundColor3 = Color3.fromRGB(65,65,72),
        BorderSizePixel = 0
    }, parent)

    Corner(track, 5)

    local fill = Create("Frame", {
        Size = UDim2.new(
            (initial-minValue)/(maxValue-minValue),0,
            1,0
        ),
        BackgroundColor3 = Color3.fromRGB(80,150,230),
        BorderSizePixel = 0
    }, track)

    Corner(fill, 5)

    local knob = Create("Frame", {
        AnchorPoint = Vector2.new(0.5,0.5),
        Position = UDim2.new(
            (initial-minValue)/(maxValue-minValue),0,
            0.5,0
        ),
        Size = UDim2.fromOffset(13,13),
        BackgroundColor3 = Color3.new(1,1,1),
        BorderSizePixel = 0
    }, track)

    Corner(knob, 20)

    local active = false

    local function SetFromX(x)
        local percent = math.clamp(
            (x-track.AbsolutePosition.X)/track.AbsoluteSize.X,
            0,1
        )

        local value = math.floor(
            minValue + percent*(maxValue-minValue) + 0.5
        )

        fill.Size = UDim2.new(percent,0,1,0)
        knob.Position = UDim2.new(percent,0,0.5,0)
        valueLabel.Text = tostring(value)

        callback(value)
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            active = true
            SetFromX(input.Position.X)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if active and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            SetFromX(input.Position.X)
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            active = false
        end
    end)

end

CreateSlider(
    SettingsPage,
    "Largura do menu",
    10,
    50,
    600,
    Settings.Width,
    function(value)
        Settings.Width = value
        UpdateSize()
    end
)

CreateSlider(
    SettingsPage,
    "Altura do menu",
    65,
    50,
    600,
    Settings.Height,
    function(value)
        Settings.Height = value
        UpdateSize()
    end
)

-- =========================================
-- IMAGEM DO MENU
-- =========================================

local ImageSection = Button(
    SettingsPage,
    "Selecionar imagem do menu     ▼",
    UDim2.fromOffset(5,125),
    UDim2.new(1,-15,0,31),
    function()
        ImageList.Visible = not ImageList.Visible
    end
)

local ImageList = Create("Frame", {
    Position = UDim2.fromOffset(5,160),
    Size = UDim2.new(1,-15,0,0),
    BackgroundTransparency = 1,
    Visible = false
}, SettingsPage)

ImageList.Size = UDim2.new(1,-15,0,0)

local function ApplyImage(id)
    Settings.Image = id
    Menu.BackgroundTransparency = 0
    Menu.BackgroundColor3 = Settings.MenuColor
    Menu:SetAttribute("SelectedImage", id)
end

local function CreateImageOption(name, id, index)
    Button(
        ImageList,
        name,
        UDim2.fromOffset(0,(index-1)*31),
        UDim2.new(1,0,0,27),
        function()
            ApplyImage(id)
        end
    )
end

Button(
    ImageList,
    "Menu normal",
    UDim2.fromOffset(0,0),
    UDim2.new(1,0,0,27),
    function()
        Settings.Image = nil
        Menu:SetAttribute("SelectedImage", nil)
        Menu.BackgroundTransparency = Settings.BackgroundTransparency
        Menu.BackgroundColor3 = Settings.MenuColor
    end
)

for i, imageData in ipairs(Images) do
    CreateImageOption(
        imageData.Name,
        imageData.ID,
        i+1
    )
end

ImageList.Size = UDim2.new(1,-15,0,186)

-- =========================================
-- PALETAS DE CORES
-- =========================================

local ColorRows = {
    {
        Name = "Cor do menu",
        Key = "MenuColor",
        Y = 355
    },
    {
        Name = "Cor das linhas",
        Key = "LineColor",
        Y = 400
    },
    {
        Name = "Cor das letras",
        Key = "TextColor",
        Y = 445
    }
}

local function ApplyColor(key, color)
    Settings[key] = color

    if key == "MenuColor" then
        Menu.BackgroundColor3 = color
        Header.BackgroundColor3 = color
        Sidebar.BackgroundColor3 = color
    elseif key == "TextColor" then
        HeaderTitle.TextColor3 = color
    end
end

for _, row in ipairs(ColorRows) do

    Label(
        SettingsPage,
        row.Name,
        12,
        UDim2.fromOffset(5,row.Y),
        UDim2.new(1,-45,0,25)
    )

    local swatch = Create("TextButton", {
        Position = UDim2.new(1,-35,0,row.Y+1),
        Size = UDim2.fromOffset(23,21),
        BackgroundColor3 = Settings[row.Key],
        Text = ""
    }, SettingsPage)

    Corner(swatch,4)
    Stroke(swatch)

    local picker = Create("Frame", {
        Position = UDim2.fromOffset(5,row.Y+27),
        Size = UDim2.new(1,-15,0,90),
        BackgroundColor3 = Color3.fromRGB(35,35,42),
        Visible = false
    }, SettingsPage)

    Corner(picker,6)
    Stroke(picker)

    local hue = 0
    local saturation = 1
    local brightness = 1

    local preview = Create("Frame", {
        Position = UDim2.fromOffset(7,7),
        Size = UDim2.fromOffset(38,38),
        BackgroundColor3 = Settings[row.Key]
    }, picker)

    Corner(preview,5)

    local function RefreshColor()
        local color = Color3.fromHSV(hue,saturation,brightness)
        preview.BackgroundColor3 = color
        swatch.BackgroundColor3 = color
        ApplyColor(row.Key,color)
    end

    local hueBar = Create("TextButton", {
        Position = UDim2.new(0,55,0,12),
        Size = UDim2.new(1,-65,0,15),
        Text = "",
        BackgroundColor3 = Color3.fromRGB(150,100,200)
    }, picker)

    Corner(hueBar,5)

    local hueGradient = Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),
            ColorSequenceKeypoint.new(0.17,Color3.fromRGB(255,255,0)),
            ColorSequenceKeypoint.new(0.33,Color3.fromRGB(0,255,0)),
            ColorSequenceKeypoint.new(0.5,Color3.fromRGB(0,255,255)),
            ColorSequenceKeypoint.new(0.67,Color3.fromRGB(0,0,255)),
            ColorSequenceKeypoint.new(0.83,Color3.fromRGB(255,0,255)),
            ColorSequenceKeypoint.new(1,Color3.fromRGB(255,0,0))
        })
    }, hueBar)

    hueBar.MouseButton1Click:Connect(function()
        hue = (hue + 0.08) % 1
        RefreshColor()
    end)

    local saturationButton = Button(
        picker,
        "Menos saturação",
        UDim2.fromOffset(55,42),
        UDim2.new(0.48,-3,0,25),
        function()
            saturation = math.max(0,saturation-0.1)
            RefreshColor()
        end
    )

    Button(
        picker,
        "Mais saturação",
        UDim2.new(0.52,0,0,42),
        UDim2.new(0.48,-7,0,25),
        function()
            saturation = math.min(1,saturation+0.1)
            RefreshColor()
        end
    )

    swatch.MouseButton1Click:Connect(function()
        picker.Visible = not picker.Visible
    end)

end

-- =========================================
-- TRANSPARÊNCIAS
-- =========================================

CreateSlider(
    SettingsPage,
    "Transparência do fundo",
    510,
    0,
    100,
    Settings.BackgroundTransparency*100,
    function(value)
        Settings.BackgroundTransparency = value/100

        if not Settings.Image then
            Menu.BackgroundTransparency = value/100
        end
    end
)

CreateSlider(
    SettingsPage,
    "Transparência dos painéis",
    565,
    0,
    100,
    Settings.PanelTransparency*100,
    function(value)
        Settings.PanelTransparency = value/100
        Header.BackgroundTransparency = value/100
        Sidebar.BackgroundTransparency = value/100
    end
)

-- =========================================
-- PREFIXO
-- =========================================

Label(
    SettingsPage,
    "Prefixo dos comandos",
    12,
    UDim2.fromOffset(5,625),
    UDim2.new(1,-10,0,22)
)

local PrefixButtons = {}

for i, prefix in ipairs(Prefixes) do

    local button = Button(
        SettingsPage,
        prefix,
        UDim2.fromOffset(5+((i-1)%6)*34,652),
        UDim2.fromOffset(29,28),
        function()

            Settings.Prefix = prefix

            for p, b in pairs(PrefixButtons) do
                b.BackgroundColor3 =
                    p == prefix
                    and Color3.fromRGB(55,125,205)
                    or Settings.MenuColor:Lerp(Color3.new(1,1,1),0.09)
            end

        end
    )

    PrefixButtons[prefix] = button

end

-- =========================================
-- SALVAR E RESETAR
-- =========================================

Button(
    SettingsPage,
    "Salvar configurações",
    UDim2.fromOffset(5,700),
    UDim2.new(0.5,-8,0,31),
    function()

        if writefile then
            pcall(function()
                writefile(
                    "ADMIM_TESTE_CONFIG.json",
                    game:GetService("HttpService"):JSONEncode({
                        Width = Settings.Width,
                        Height = Settings.Height,
                        Prefix = Settings.Prefix,
                        MenuColor = {
                            Settings.MenuColor.R,
                            Settings.MenuColor.G,
                            Settings.MenuColor.B
                        },
                        LineColor = {
                            Settings.LineColor.R,
                            Settings.LineColor.G,
                            Settings.LineColor.B
                        },
                        TextColor = {
                            Settings.TextColor.R,
                            Settings.TextColor.G,
                            Settings.TextColor.B
                        },
                        BackgroundTransparency = Settings.BackgroundTransparency,
                        PanelTransparency = Settings.PanelTransparency,
                        Image = Settings.Image
                    })
                )
            end)
        end

    end
)

Button(
    SettingsPage,
    "Resetar",
    UDim2.new(0.5,3,0,700),
    UDim2.new(0.5,-8,0,31),
    function()

        for key,value in pairs(Defaults) do
            Settings[key] = value
        end

        Menu.BackgroundColor3 = Settings.MenuColor
        Menu.BackgroundTransparency = Settings.BackgroundTransparency

        Header.BackgroundColor3 = Settings.MenuColor
        Sidebar.BackgroundColor3 = Settings.MenuColor

        Header.BackgroundTransparency = Settings.PanelTransparency
        Sidebar.BackgroundTransparency = Settings.PanelTranspar
        HeaderTitle.TextColor3 = Settings.TextColor

        UpdateSize()

        for prefix, button in pairs(PrefixButtons) do
            button.BackgroundColor3 =
                prefix == Settings.Prefix
                and Color3.fromRGB(55,125,205)
                or Settings.MenuColor:Lerp(Color3.new(1,1,1),0.09)
        end

    end
)

-- =========================================
-- CHAT PRIVADO
-- =========================================

local CommandHistory = Create("ScrollingFrame", {
    Position = UDim2.fromOffset(0,0),
    Size = UDim2.new(1,0,1,-42),
    BackgroundColor3 =
        Settings.MenuColor,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.fromOffset(0,0)
}, ChatPage)

local ChatLayout = Create("UIListLayout", {
    Padding = UDim.new(0,5),
    SortOrder = Enum.SortOrder.LayoutOrder
}, CommandHistory)

local ChatInput = Create("TextBox", {
    Position = UDim2.new(0,0,1,-36),
    Size = UDim2.new(1,-65,0,32),
    BackgroundColor3 = Color3.fromRGB(38,38,44),
    TextColor3 = Settings.TextColor,
    PlaceholderText = "Digite um comando...",
    PlaceholderColor3 = Color3.fromRGB(160,160,160),
    Text = "",
    TextSize = 12,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, ChatPage)

Corner(ChatInput,6)
local SendButton = Button(
    ChatPage,
    "Enviar",
    UDim2.new(1,-58,1,-36),
    UDim2.fromOffset(58,32),
    function()
        RunCommand(ChatInput.Text,"Private")
        ChatInput.Text = ""
    end
)

-- =========================================
-- REGISTRO DE COMANDOS
-- =========================================

local CommandRegistry = {}

local function AddMessage(author,message)

    local item = Label(
        CommandHistory,
        "["..author.."] "..tostring(message),
        11,
        UDim2.fromOffset(5,0),
        UDim2.new(1,-10,0,24)
    )
    item.AutomaticSize = Enum.AutomaticSize.Y
    item.Size = UDim2.new(1,-10,0,24)
    item.LayoutOrder = #CommandHistory:GetChildren()

    task.defer(function()
        CommandHistory.CanvasSize = UDim2.fromOffset(
            0,
            ChatLayout.AbsoluteContentSize.Y+10
        )

        CommandHistory.CanvasPosition = Vector2.new(
            0,
            math.max(0,ChatLayout.AbsoluteContentSize.Y)
        )
    end)

end

local function AddCommand(name,description,callback)

    CommandRegistry[name] = {
        Name = name,
        Description = description,
        Callback = callback
    }

end
local function RunCommand(raw,source)

    local text = string.lower(
        (raw or ""):match("^%s*(.-)%s*$")
    )

    local prefix = Settings.Prefix

    if source == "Private" and text:sub(1,1) == prefix then
        text = text:sub(2)
    end

    local command, args = text:match("^(%S+)%s*(.*)$")

    if not command then return end

    local fullCommand = command

    if args ~= "" then
        fullCommand = command.." "..args
    end

    if fullCommand == "abrir menu" then

        Menu.Visible = true
        Floating.Visible = true
        AddMessage("ADMIM","Menu aberto.")
        return

    elseif fullCommand == "fechar menu" then
        Menu.Visible = false
        Floating.Visible = false
        AddMessage("ADMIM","Menu ocultado em segundo plano.")
        return

    end

    local imageNumber = fullCommand:match("^imagem menu (%d+)$")

    if imageNumber then

        local index = tonumber(imageNumber)
        local imageData = Images[index]

        if imageData then
            ApplyImage(imageData.ID)
            AddMessage("ADMIM","Imagem selecionada: "..imageData.Name)
        else
            AddMessage("ADMIM","Número de imagem inválido.")
        end

        return
    end

    AddMessage("ADMIM","Comando não encontrado: "..fullCommand)

end
AddCommand("abrir menu","Abre o menu",function()
    Menu.Visible = true
    Floating.Visible = true
    return "Menu aberto."
end)

AddCommand("fechar menu","Oculta o menu",function()
    Menu.Visible = false
    Floating.Visible = false
    return "Menu ocultado."
end)

for i = 1,5 do

    AddCommand(
        "imagem menu "..i,
        "Seleciona a imagem "..i,
        function()
            ApplyImage(Images[i].ID)
            return "Imagem selecionada: "..Images[i].Name
        end
    )

end

ChatInput.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        RunCommand(ChatInput.Text,"Private")
        ChatInput.Text = ""
    end
end)
-- =========================================
-- CHAT PÚBLICO
-- =========================================

local function ProcessPublicMessage(message)

    if type(message) ~= "string" then return end

    local prefix = Settings.Prefix

    if type(prefix) ~= "string" or #prefix ~= 1 then
        return
    end

    if message:sub(1,1) ~= prefix then
        return
    end

    local commandText = message:sub(2):match("^%s*(.-)%s*$")
    if commandText == "" then return end

    RunCommand(commandText,"Server")

end

pcall(function()

    Player.Chatted:Connect(function(message)
        ProcessPublicMessage(message)
    end)

end)

pcall(function()

    TextChatService.MessageReceived:Connect(function(message)

        if not message.TextSource then return end

        if message.TextSource.UserId ~= Player.UserId then
            return
        end

        ProcessPublicMessage(message.Text)
                end)

end)

-- =========================================
-- BOTÃO FLUTUANTE
-- =========================================

Floating.MouseButton1Click:Connect(function()
    Menu.Visible = not Menu.Visible
end)

-- =========================================
-- AJUSTES INICIAIS
-- =========================================

UpdateSize()

for prefix, button in pairs(PrefixButtons) do
    button.BackgroundColor3 =
        prefix == Settings.Prefix
        and Color3.fromRGB(55,125,205)
        or Settings.MenuColor:Lerp(Color3.new(1,1,1),0.09)
end
ShowPage("Home")

AddMessage("ADMIM","Sistema de teste iniciado.")
AddMessage("ADMIM","Prefixo atual: "..Settings.Prefix)

print("[ADMIM HUB] Menu de teste carregado.")
