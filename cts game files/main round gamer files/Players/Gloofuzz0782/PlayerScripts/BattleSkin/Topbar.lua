-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.BattleSkin.Topbar
-- Decompile time: 0.90 ms

local Spawn = require(script.Parent.Spawn)
return {
    roots = function(a1) -- Line: 5
        return {a1:FindFirstChild("gameplay")}
    end,
    apply = function(a1, a2) -- Line: 9; upvalues: Spawn (val)
        local gameplay = a2:FindFirstChild("gameplay")
        Spawn.bar(a1, gameplay and gameplay:FindFirstChild("top"))
    end,
}