-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Hooks.useShopHasItems
-- Decompile time: 0.83 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent
local SignalsReact = require(Parent.SignalsReact)
local GetOffersStore = require(InExperienceOffers.Stores.GetOffersStore)

return function() -- Line: 12; upvalues: SignalsReact (val), GetOffersStore (val)
    return SignalsReact.useSignalState(GetOffersStore(false).getShopHasItems)
end