-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerPlayer.ServerPlayerInstaller
-- Decompile time: 0.90 ms

local RobloxGui = (game:GetService("CoreGui")):WaitForChild("RobloxGui")
local ServerUtil = require(RobloxGui.Modules.Server.ServerUtil)

return function() -- Line: 5; upvalues: ServerUtil (val)
    if (game:GetService("StarterPlayer")):FindFirstChild("PlayerSettings") == nil then
        local v1 = Instance.new("ModuleScript")
        v1.Name = "PlayerSettings"
        v1.Source = ServerUtil.getSourceForServerScript(script.Parent.DefaultServerPlayerModules:WaitForChild("PlayerSettings"))
        v1.Parent = game:GetService("StarterPlayer")
        v1.Archivable = false
    end
end