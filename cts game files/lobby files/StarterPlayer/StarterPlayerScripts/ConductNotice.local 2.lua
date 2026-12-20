-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["ConductNotice.local 2"]
-- Decompile time: 1.21 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Prompt = require(ReplicatedStorage:WaitForChild("Prompt"))
local ConductNotice = ReplicatedStorage:WaitForChild("ConductNotice", 60)

if not ConductNotice then
    return
end

ConductNotice.OnClientEvent:Connect(function(a1, a2) -- Line: 10; upvalues: Prompt (val), ConductNotice (val)
    Prompt.Send({
        Icon = "rbxassetid://135600021689311",
        Duration = (1 / 0),
        Button1 = "Ok",
        Title = a1,
        Text = a2,
        Callback = function() -- Line: 17; upvalues: ConductNotice (upval)
            ConductNotice:FireServer("seen")
        end,
    })
end)