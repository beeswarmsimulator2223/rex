-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.SetupFunctions.registerSetCores
-- Decompile time: 0.87 ms

local StarterGui = game:GetService("StarterGui")
local Parent_2 = script.Parent.Parent
local SetRespawnBehavior = require(Parent_2.Actions.SetRespawnBehavior)

return function(a1) -- Line: 8; upvalues: StarterGui (val), SetRespawnBehavior (val)
    StarterGui:RegisterSetCore(
        "ResetButtonCallback",
        function(a1_2) -- Line: 9; upvalues: a1 (val), SetRespawnBehavior (upval)
            local v1 = true
            local v2 = nil

            if typeof(a1_2) == "boolean" then
                v1 = a1_2
                v2 = nil
            elseif typeof(a1_2) ~= "Instance" or not a1_2:IsA("BindableEvent") then
                error("ResetButtonCallback must be set to a BindableEvent or a boolean", 0)
            else
                v1 = true
                v2 = a1_2
            end

            a1:dispatch((SetRespawnBehavior(v1, v2)))
        end
    )
end