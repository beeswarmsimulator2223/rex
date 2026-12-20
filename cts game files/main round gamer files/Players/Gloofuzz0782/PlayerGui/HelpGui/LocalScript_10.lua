-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.HelpGui.KB.B.TextLabel.LocalScript
-- Decompile time: 0.76 ms

local MouseModule = require(game.ReplicatedStorage:WaitForChild("MouseModule"))
local ModuleScript = require(script.Parent.Parent.Parent.ModuleScript)
local v1, v2 = MouseModule.MouseEnterLeaveEvent(script.Parent.Parent)

v1:Connect(function() -- Line: 5; upvalues: ModuleScript (val)
    ModuleScript.CreateGui(script.Parent.Text, "Press to toggle binoculars. In this view, your sight is 2 studs above the tank roof, allowing you to peek over hills. Hold click to get the gun aligned to your view.")
end)

v2:Connect(function() -- Line: 9; upvalues: ModuleScript (val)
    ModuleScript.DestroyGui()
end)