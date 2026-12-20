-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceModel.AvatarExperienceModel.Stores.LayeredClothingEntryPageStore.createLayeredClothingEntryPageStore
-- Decompile time: 1.26 ms

local Parent = script:FindFirstAncestor("AvatarExperienceModel").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local AvatarScreen = (require(Parent.AvatarExperienceNavigation)).Enums.AvatarScreen

return function() -- Line: 20; upvalues: createSessionScopedSignal (val), AvatarScreen (val)
    local v1, u4 = createSessionScopedSignal(AvatarScreen.None)
    return {
        getEntryPage = v1,
        setEntryPage = function(a1) -- Line: 24; upvalues: u4 (val); types: a1: string
            u4(a1)
        end,
        reset = function() -- Line: 28; upvalues: u4 (val), AvatarScreen (upval)
            u4(AvatarScreen.None)
        end,
    }
end