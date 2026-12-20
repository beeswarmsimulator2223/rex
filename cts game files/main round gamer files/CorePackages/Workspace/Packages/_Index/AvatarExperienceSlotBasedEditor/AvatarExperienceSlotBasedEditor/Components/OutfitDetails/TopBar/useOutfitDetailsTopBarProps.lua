-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.OutfitDetails.TopBar.useOutfitDetailsTopBarProps
-- Decompile time: 0.62 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
local useStatusBarHeight = require(Parent.RobloxAppHooks).useStatusBarHeight

require(script.Parent.OutfitDetailsTopBar)

return function(a1) -- Line: 14; upvalues: useStatusBarHeight (val); types: a1: table
    return {
        statusBarHeight = useStatusBarHeight(),
        LayoutOrder = a1.LayoutOrder,
        onClose = a1.onClose,
    }
end