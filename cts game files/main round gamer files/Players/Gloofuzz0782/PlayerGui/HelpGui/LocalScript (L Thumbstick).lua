-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.HelpGui.Gamepad["L Thumbstick"].LocalScript
-- Decompile time: 0.48 ms

local MouseModule = require(game.ReplicatedStorage:WaitForChild("MouseModule"))
local ModuleScript = require(script.Parent.Parent.Parent.KB.ModuleScript)
local v1, v2 = MouseModule.MouseEnterLeaveEvent(script.Parent)

v1:Connect(function() -- Line: 5; upvalues: ModuleScript (val)
    ModuleScript.CreateGui(script.Parent.Name, "Vehicle movement")
end)

v2:Connect(function() -- Line: 9; upvalues: ModuleScript (val)
    ModuleScript.DestroyGui()
end)