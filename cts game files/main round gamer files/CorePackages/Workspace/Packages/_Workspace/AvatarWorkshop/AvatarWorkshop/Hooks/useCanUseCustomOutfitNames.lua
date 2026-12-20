-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Hooks.useCanUseCustomOutfitNames
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy

local function selectCanUseCustomOutfitNames(a1) -- Line: 14
    return a1.getCustomOutfitNames()
end

return function() -- Line: 18; upvalues: useAppPolicy (val), selectCanUseCustomOutfitNames (val)
    return useAppPolicy(selectCanUseCustomOutfitNames)
end