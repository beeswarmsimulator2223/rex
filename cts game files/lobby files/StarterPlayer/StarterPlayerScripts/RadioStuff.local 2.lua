-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["RadioStuff.local 2"]
-- Decompile time: 0.68 ms

local u0 = true
local Radio = workspace.Garage.Radio

Radio.ClickDetector.MouseClick:Connect(function() -- Line: 4; upvalues: u0 (ref), Radio (val)
    u0 = not u0
    Radio.Sound.Playing = u0
end)