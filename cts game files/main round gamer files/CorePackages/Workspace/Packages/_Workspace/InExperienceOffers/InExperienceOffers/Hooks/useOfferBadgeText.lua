-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Hooks.useOfferBadgeText
-- Decompile time: 1.36 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent
local SignalsReact = require(Parent.SignalsReact)
local GetOffersStore = require(InExperienceOffers.Stores.GetOffersStore)
local getOfferBadgeText = require(InExperienceOffers.Utils.getOfferBadgeText)

return function(a1)
    -- Line: 9
    -- upvalues: SignalsReact (val), GetOffersStore (val), getOfferBadgeText (val)
    -- types: a1: string?
    return getOfferBadgeText(SignalsReact.useSignalState(GetOffersStore(false).getOffers), a1)
end