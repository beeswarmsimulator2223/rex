-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.HelpGui.KB.R.TextLabel.LocalScript
-- Decompile time: 0.74 ms

local MouseModule = require(game.ReplicatedStorage:WaitForChild("MouseModule"))
local ModuleScript = require(script.Parent.Parent.Parent.ModuleScript)
local v1, v2 = MouseModule.MouseEnterLeaveEvent(script.Parent.Parent)

v1:Connect(function() -- Line: 5; upvalues: ModuleScript (val)
    ModuleScript.CreateGui(script.Parent.Text, "Fire secondary missiles/rockets if your vehicle has them")
end)

v2:Connect(function() -- Line: 9; upvalues: ModuleScript (val)
    ModuleScript.DestroyGui()
end)