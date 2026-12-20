-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.useOfferNineDotActivityIndicator
-- Decompile time: 1.28 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local InExperienceOffers = require(CorePackages.Workspace.Packages.InExperienceOffers)
local useNineDotActivityIndicator = require(Chrome.ChromeShared.Hooks.useNineDotActivityIndicator)
local getOffersStore = InExperienceOffers.getOffersStore
local NotificationLocation = InExperienceOffers.NotificationLocation

return function()
    -- Line: 22
    -- upvalues: SignalsReact (val), getOffersStore (val), useNineDotActivityIndicator (val), NotificationLocation (val)
    useNineDotActivityIndicator("in_experience_offers", (SignalsReact.useSignalState(getOffersStore(false).getOfferNotificationShownWithEnum)) == NotificationLocation.Hamburger)
end