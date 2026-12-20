-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.HelpGui.KB.C.TextLabel.LocalScript
-- Decompile time: 0.68 ms

local MouseModule = require(game.ReplicatedStorage:WaitForChild("MouseModule"))
local ModuleScript = require(script.Parent.Parent.Parent.ModuleScript)
local v1, v2 = MouseModule.MouseEnterLeaveEvent(script.Parent.Parent)

v1:Connect(function() -- Line: 5; upvalues: ModuleScript (val)
    ModuleScript.CreateGui(script.Parent.Text, "Hold to look around. Your turret/gun will be locked to your last mouse position.")
end)

v2:Connect(function() -- Line: 9; upvalues: ModuleScript (val)
    ModuleScript.DestroyGui()
end)