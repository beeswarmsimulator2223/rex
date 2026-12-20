-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.HelpGui.KB.Alt.TextLabel.LocalScript
-- Decompile time: 0.61 ms

local MouseModule = require(game.ReplicatedStorage:WaitForChild("MouseModule"))
local ModuleScript = require(script.Parent.Parent.Parent.ModuleScript)
local v1, v2 = MouseModule.MouseEnterLeaveEvent(script.Parent.Parent)

v1:Connect(function() -- Line: 5; upvalues: ModuleScript (val)
    ModuleScript.CreateGui(script.Parent.Text, "Hold to unlock mouse cursor. Used for indicating on the minimap and viewing shell info, etc.")
end)

v2:Connect(function() -- Line: 9; upvalues: ModuleScript (val)
    ModuleScript.DestroyGui()
end)