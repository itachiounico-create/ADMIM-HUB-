
local ESP = {}

ESP.Enabled = false

function ESP.Init(Settings)
    print("ADMIM HUB: ESP carregado")
end

function ESP.SetEnabled(Value)
    ESP.Enabled = Value
end

return ESP
