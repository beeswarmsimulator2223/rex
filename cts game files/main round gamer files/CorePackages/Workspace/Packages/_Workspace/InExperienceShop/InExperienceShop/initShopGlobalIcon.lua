-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.initShopGlobalIcon
-- Decompile time: 5.18 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local InExperienceOffers = require(Parent.InExperienceOffers)
local FFlagEnableExperienceShopGlobalIcon = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local FFlagOfferNotifyOnGlobalIcon = SharedFlags.FFlagOfferNotifyOnGlobalIcon
local FFlagEnableFreeTrialBlueDot = require(InExperienceShop.Flags.FFlagEnableFreeTrialBlueDot)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local GetShopGlobalIconStore = require(InExperienceShop.Stores.GetShopGlobalIconStore)

return function()
    -- Line: 21
    -- upvalues: FFlagEnableExperienceShopGlobalIcon (val), GetShopGlobalIconStore (val), Signals (val)
    -- upvalues: getInExperienceShopStore (val), FFlagOfferNotifyOnGlobalIcon (val), InExperienceOffers (val)
    -- upvalues: FFlagEnableFreeTrialBlueDot (val), InExperienceShop (val)
    if not FFlagEnableExperienceShopGlobalIcon then
        return nil
    end

    local u4 = GetShopGlobalIconStore(false)
    local u5 = nil
    u5 = Signals.createEffect(function(a1)
        -- Line: 31
        -- upvalues: getInExperienceShopStore (upval), u4 (val), FFlagOfferNotifyOnGlobalIcon (upval)
        -- upvalues: InExperienceOffers (upval), u5 (ref)
        local v1 = getInExperienceShopStore(false)

        if v1.getLoading(a1) or not v1.getGlobalIconBackendEnabled(a1) then
            return
        end

        u4.setEnabled(true)

        if FFlagOfferNotifyOnGlobalIcon then
            InExperienceOffers.getOffersStore(false).setInExperienceShopGlobalIconAvailable(true)
        end

        if not FFlagOfferNotifyOnGlobalIcon then
            u4.setStatusIndicatorEnabled(v1.getGlobalIconHasNewOffers(a1))
        end

        task.defer(function() -- Line: 46; upvalues: u5 (upval)
            if u5 then
                u5()

                u5 = nil
            end
        end)
    end)
    local u17 = nil

    if FFlagOfferNotifyOnGlobalIcon then
        u17 = Signals.createEffect(function(a1) -- Line: 61; upvalues: InExperienceOffers (upval), u4 (val)
            u4.setStatusIndicatorEnabled((InExperienceOffers.getOffersStore(a1).getOfferNotificationShownWithEnum(a1)) == InExperienceOffers.NotificationLocation.GlobalIcon)
        end)
    end

    local u29 = nil

    if FFlagEnableFreeTrialBlueDot then
        local submitFreeTrialBlueDot = require(InExperienceShop.submitFreeTrialBlueDot)
        u29 = Signals.createEffect(function(a1) -- Line: 76; upvalues: submitFreeTrialBlueDot (val), u4 (val)
            local v1 = submitFreeTrialBlueDot.isShopIconBlueDotShowing(a1)
            u4.setFreeTrialStatusIndicatorEnabled(v1)

            if v1 then
                submitFreeTrialBlueDot.reportMounted()
                submitFreeTrialBlueDot.reportViewed()
            end
        end)
    end

    return function()
        -- Line: 86
        -- upvalues: u5 (ref), u17 (ref), u29 (ref), u4 (val), FFlagOfferNotifyOnGlobalIcon (upval)
        -- upvalues: InExperienceOffers (upval)
        if u5 then
            u5()

            u5 = nil
        end

        if u17 then
            u17()

            u17 = nil
        end

        if u29 then
            u29()

            u29 = nil
            u4.setFreeTrialStatusIndicatorEnabled(false)
        end

        if FFlagOfferNotifyOnGlobalIcon then
            InExperienceOffers.getOffersStore(false).setInExperienceShopGlobalIconAvailable(false)
        end
    end
end