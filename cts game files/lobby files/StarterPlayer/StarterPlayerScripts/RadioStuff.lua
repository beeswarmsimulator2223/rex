-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.RadioStuff
-- Decompile time: 1.22 ms

local u0 = true
local Radio = workspace.Garage.Radio

Radio.ClickDetector.MouseClick:Connect(function() -- Line: 4; upvalues: u0 (ref), Radio (val)
    u0 = not u0
    Radio.Sound.Playing = u0
end)