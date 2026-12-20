-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.getInventorySearchFetchKey
-- Decompile time: 0.31 ms

local getInventorySearchKey = require(script.Parent.getInventorySearchKey)
return function(a1, a2) -- Line: 10; upvalues: getInventorySearchKey (val); types: a1: string, a2: string
    return (("%*-%*"):format(getInventorySearchKey(a1), a2))
end