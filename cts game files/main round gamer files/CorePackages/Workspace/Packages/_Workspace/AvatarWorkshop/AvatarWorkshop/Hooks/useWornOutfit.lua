-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Hooks.useWornOutfit
-- Decompile time: 2.27 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.DataHydration.AvatarInventory)

local SignalsReact = require(Parent.SignalsReact)
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local getWornOutfitStore = require(AvatarWorkshop.Stores.Getters.getWornOutfitStore)
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 18
    -- upvalues: useSignalState (val), getWornOutfitStore (val), FFlagAXAvatarWorkshopPinning (val)
    -- types: a1: string?
    local v1 = useSignalState(getWornOutfitStore)
    local v2 = useSignalState(v1.getWornOutfit)
    local v3 = if not FFlagAXAvatarWorkshopPinning then nil else useSignalState(v1.getWornOutfits)

    if FFlagAXAvatarWorkshopPinning and a1 and v3 then
        for i, j in v3 do
            if tostring(j.itemId) == a1 then
                return j
            end
        end
    end

    return v2
end