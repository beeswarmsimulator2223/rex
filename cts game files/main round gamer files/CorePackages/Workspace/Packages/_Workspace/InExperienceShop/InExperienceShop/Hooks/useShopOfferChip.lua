-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Hooks.useShopOfferChip
-- Decompile time: 7.94 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagHideOfferNotificationsWhenShopEmpty = (require(Parent.SharedFlags)).FFlagHideOfferNotificationsWhenShopEmpty
local InExperienceOffers = require(Parent.InExperienceOffers)
local useOffersForKey = InExperienceOffers.Hooks.useOffersForKey
local selectActiveOffer = InExperienceOffers.Utils.selectActiveOffer
local useRemainingTimeText = InExperienceOffers.Hooks.useRemainingTimeText
local useShopHasItems = InExperienceOffers.Hooks.useShopHasItems
local OfferDialogState = require(InExperienceShop.Components.OfferDialogs.OfferDialogState)
local useCloseOnCoreMenu = require(InExperienceShop.Hooks.useCloseOnCoreMenu)
local useOfferModalText = require(InExperienceShop.Hooks.useOfferModalText)
local FFlagShopCloseOfferDialogOnCoreMenu = require(InExperienceShop.Flags.FFlagShopCloseOfferDialogOnCoreMenu)
local FFlagShowLargerOfferBannerOnDesktop2 = require(InExperienceShop.Flags.FFlagShowLargerOfferBannerOnDesktop2)

return function(a1, a2)
    -- Line: 55
    -- upvalues: useOffersForKey (val), React (val), selectActiveOffer (val), useRemainingTimeText (val)
    -- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (val), useShopHasItems (val), useLocalization (val)
    -- upvalues: FFlagShowLargerOfferBannerOnDesktop2 (val), useOfferModalText (val), OfferDialogState (val)
    -- upvalues: FFlagShopCloseOfferDialogOnCoreMenu (val), useCloseOnCoreMenu (val)
    -- types: a1: string, a2: boolean?
    local v1
    local u4 = useOffersForKey(a1)
    local v2 = {u4}
    local v3 = React.useMemo(
        function() -- Line: 59; upvalues: selectActiveOffer (upval), u4 (val)
            return selectActiveOffer(u4, "banner")
        end,
        v2
    )
    local banner = if v3 == nil then nil else v3.presentationData.banner
    v2 = useRemainingTimeText(v3 and v3.expirationTimeInUTC or nil)
    local v4 = FFlagHideOfferNotificationsWhenShopEmpty and not useShopHasItems()
    local v5 = false

    if v3 ~= nil then
        v5 = v2 ~= nil
    end

    if v4 then
        v5 = false
    end

    local v6 = useLocalization({
        offerEndTime = {
            "Feature.InExperienceShop.Label.OfferEndTime",
            offer = if banner == nil then "" else banner.title,
            timeRemaining = v2 or "",
        },
    })
    local title_2 = nil
    local icon = nil

    if v5 and banner ~= nil then
        title_2 = if not a2 then v6.offerEndTime else banner.title
        icon = banner.icon
    end

    local modal = if banner == nil then nil else banner.modal
    local expirationTimeInUTC_2 = if v3 == nil then nil else v3.expirationTimeInUTC

    if not FFlagShowLargerOfferBannerOnDesktop2 then
        v1 = {viewTermsText = "", bodyText = if not modal then "" else modal.body}
    else
        local v7 = if not modal then nil else v2
        v1 = useOfferModalText(if not modal then "" else modal.body, v7)
    end

    local v8, u115 = React.useState(OfferDialogState.None)
    local v9 = React.useCallback(
        function() -- Line: 123; upvalues: u115 (val), OfferDialogState (upval)
            u115(OfferDialogState.Details)
        end,
        {}
    )
    local v10 = React.useCallback(
        function() -- Line: 126; upvalues: u115 (val), OfferDialogState (upval)
            u115(OfferDialogState.Terms)
        end,
        {}
    )
    local v11 = React.useCallback(
        function() -- Line: 131; upvalues: u115 (val), OfferDialogState (upval)
            u115(OfferDialogState.None)
        end,
        {}
    )

    if FFlagShopCloseOfferDialogOnCoreMenu then
        useCloseOnCoreMenu(v11)
    end

    return {
        showOfferChip = v5,
        offerChipText = title_2,
        offerChipIcon = icon,
        offerModal = modal,
        offerExpirationTimeInUTC = expirationTimeInUTC_2,
        offerBodyText = v1.bodyText,
        offerViewTermsText = v1.viewTermsText,
        offerDialog = v8,
        onOfferChipActivated = v9,
        onOfferViewTerms = v10,
        onOfferShopNow = v11,
        onOfferDetailsClose = v11,
        onOfferTermsClose = v11,
    }
end