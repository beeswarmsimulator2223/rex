-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["QuidGift.local 2"]
-- Decompile time: 1.69 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Prompt = require(ReplicatedStorage:WaitForChild("Prompt"))
local QuidGift = ReplicatedStorage:WaitForChild("QuidGift")

local function commas(a1) -- Line: 6
    local v1, v2
    local v3 = tostring((math.floor(a1)))

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

QuidGift.OnClientEvent:Connect(function(a1, a2) -- Line: 15; upvalues: Prompt (val), commas (val)
    local Send = Prompt.Send
    local v1 = {Title = "Quid gift", Duration = 10}
    local v2 = commas(a2)
    v1.Text = ("%* gifted you %* Quid. Rejoin to receive your gift."):format(not (a1 == "") and a1 or "Someone", v2)

    Send(v1)
end)