-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Utils.createOfferBadgeTextSignal
-- Decompile time: 2.61 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent
local Signals = require(Parent.Signals)
local FFlagHideOfferNotificationsWhenShopEmpty = require(Parent.SharedFlags).FFlagHideOfferNotificationsWhenShopEmpty
local GetOffersStore = require(InExperienceOffers.Stores.GetOffersStore)
local getOfferBadgeText = require(InExperienceOffers.Utils.getOfferBadgeText)

return function(a1)
    -- Line: 10
    -- upvalues: Signals (val), FFlagHideOfferNotificationsWhenShopEmpty (val), GetOffersStore (val)
    -- upvalues: getOfferBadgeText (val)
    -- types: a1: string
    return Signals.createComputed(function(a1_2)
        -- Line: 11
        -- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (upval), GetOffersStore (upval), getOfferBadgeText (upval)
        -- upvalues: a1 (val)
        if FFlagHideOfferNotificationsWhenShopEmpty and not GetOffersStore(false).getShopHasItems(a1_2) then
            return nil
        end

        return getOfferBadgeText(GetOffersStore(false).getOffers(a1_2), a1)
    end)
end