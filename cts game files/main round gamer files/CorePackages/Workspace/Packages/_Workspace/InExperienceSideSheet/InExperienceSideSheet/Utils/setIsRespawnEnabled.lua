-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.setIsRespawnEnabled
-- Decompile time: 0.98 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Enums = require(InExperienceSideSheet.Common.Enums)
local GetActionBindingsStore = require(InExperienceSideSheet.Stores.GetActionBindingsStore)

return function(a1) -- Line: 7; upvalues: GetActionBindingsStore (val), Enums (val); types: a1: boolean
    local v1 = GetActionBindingsStore().sessionActionBindings[Enums.ActionBinding.Respawn]

    if v1 then
        v1.setIsEnabled(a1)
    end
end