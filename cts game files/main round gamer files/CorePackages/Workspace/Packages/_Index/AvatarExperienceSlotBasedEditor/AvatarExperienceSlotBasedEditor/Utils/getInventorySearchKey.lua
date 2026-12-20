-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.getInventorySearchKey
-- Decompile time: 0.42 ms

local InventorySearchConstants = require(script.Parent.Parent.InventorySearchConstants)
return function(a1) -- Line: 7; upvalues: InventorySearchConstants (val); types: a1: string
    return InventorySearchConstants.KeyPrefix .. a1
end