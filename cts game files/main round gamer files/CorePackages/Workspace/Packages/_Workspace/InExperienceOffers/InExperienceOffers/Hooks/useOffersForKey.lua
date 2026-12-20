-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Hooks.useOffersForKey
-- Decompile time: 1.04 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent
local SignalsReact = require(Parent.SignalsReact)
local GetOffersStore = require(InExperienceOffers.Stores.GetOffersStore)
local getOffersForKey = require(InExperienceOffers.Utils.getOffersForKey)

require(InExperienceOffers.Types)

return function(a1)
    -- Line: 15
    -- upvalues: GetOffersStore (val), SignalsReact (val), getOffersForKey (val)
    -- types: a1: string
    return getOffersForKey(SignalsReact.useSignalState((GetOffersStore(false)).getOffers), a1)
end