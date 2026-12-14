
--========================================================
--                 ADMIM HUB V4
--                   SETTINGS
--========================================================

local Settings = {}

Settings.Defaults = {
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

Settings.Colors = {
    RED = Color3.fromRGB(135,38,43),
    WHITE = Color3.fromRGB(245,245,245),
    GRAY = Color3.fromRGB(155,155,160),
    DARK = Color3.fromRGB(15,15,18)
}

Settings.OpenImage = "rbxassetid://15934136165"

Settings.Images = {
    {Name="Sniper",ID="8870917009"},
    {Name="Soldados",ID="9668855945"},
    {Name="Ghost Call of Duty",ID="110369378001988"},
    {Name="Militar Brasil",ID="71437821949921"},
    {Name="Cute Girl",ID="11696860026"},
    {Name="Naruto e Sasuke",ID="7532953963"},
    {Name="Itachi",ID="6439629435"},
    {Name="Akatsuki",ID="6035939636"}
}

Settings.Palettes = {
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

return Settings

