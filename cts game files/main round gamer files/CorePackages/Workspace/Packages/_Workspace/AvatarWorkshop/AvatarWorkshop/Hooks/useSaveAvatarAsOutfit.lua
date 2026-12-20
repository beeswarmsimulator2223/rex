-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Hooks.useSaveAvatarAsOutfit
-- Decompile time: 1.02 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local SignalsReact = require(Parent.SignalsReact)

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)

local getOutfitSaverStore = require(AvatarWorkshop.Stores.Getters.getOutfitSaverStore)
local useSignalState = SignalsReact.useSignalState

return function() -- Line: 25; upvalues: useSignalState (val), getOutfitSaverStore (val)
    local v1 = useSignalState(getOutfitSaverStore)
    return {
        saveAvatarAsOutfit = v1.saveAvatarAsOutfit,
        isSaving = useSignalState(v1.getIsSaving),
    }
end