
local Modules = {}

Modules.Main = nil
Modules.Aimbot = nil
Modules.ESP = nil
Modules.Settings = nil

function Modules.Init(Load)
    Modules.Settings = Load("Settings")
    Modules.Main = Load("Main")
    Modules.Aimbot = Load("Aimbot")
    Modules.ESP = Load("ESP")

    Modules.Main.Init(Modules.Settings)
    Modules.Aimbot.Init(Modules.Settings)
    Modules.ESP.Init(Modules.Settings)
end

return Modules
