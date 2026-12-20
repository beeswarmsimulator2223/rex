-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.HelpGui.KB.N.TextLabel.LocalScript
-- Decompile time: 0.80 ms

local MouseModule = require(game.ReplicatedStorage:WaitForChild("MouseModule"))
local ModuleScript = require(script.Parent.Parent.Parent.ModuleScript)
local v1, v2 = MouseModule.MouseEnterLeaveEvent(script.Parent.Parent)

v1:Connect(function() -- Line: 5; upvalues: ModuleScript (val)
    ModuleScript.CreateGui(script.Parent.Text, "Toggle thermals. Only available if your tank has it.")
end)

v2:Connect(function() -- Line: 9; upvalues: ModuleScript (val)
    ModuleScript.DestroyGui()
end)