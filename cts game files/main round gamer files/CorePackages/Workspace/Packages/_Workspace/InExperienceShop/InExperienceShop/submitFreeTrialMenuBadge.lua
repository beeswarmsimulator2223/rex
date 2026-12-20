-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.submitFreeTrialMenuBadge
-- Decompile time: 14.02 ms

local LocalizationService = game:GetService("LocalizationService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Signals = require(Parent.Signals)
local Localization = require(Parent.AppLocales).Localization
local NotificationsOrchestrator = require(Parent.NotificationsOrchestrator)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local FIntMaxTrialBadgeImpressions = require(InExperienceShop.Flags.FIntMaxTrialBadgeImpressions)
local FStringTrialBadgeLifecycleKey = require(InExperienceShop.Flags.FStringTrialBadgeLifecycleKey)
local FIntTrialBadgeCooldownSeconds = require(InExperienceShop.Flags.FIntTrialBadgeCooldownSeconds)
local FFlagTrialNotificationBadgeOnStudio = require(InExperienceShop.Flags.FFlagTrialNotificationBadgeOnStudio)
local FFlagEnableActiveFreeTrialShopMenuBadge = require(InExperienceShop.Flags.FFlagEnableActiveFreeTrialShopMenuBadge)
local FFlagEnableRedeemedFreeTrialShopMenuBadge = require(InExperienceShop.Flags.FFlagEnableRedeemedFreeTrialShopMenuBadge)

require(InExperienceShop.Types)

local u52 = nil
local u53 = nil
local u56, u57 = Signals.createSignal(nil)

local function hasTrialToBadge(a1)
    -- Line: 30
    -- upvalues: FFlagEnableActiveFreeTrialShopMenuBadge (val), FFlagEnableRedeemedFreeTrialShopMenuBadge (val)
    if next(a1.available) ~= nil then
        return true
    end

    if FFlagEnableActiveFreeTrialShopMenuBadge and next(a1.active) ~= nil then
        return true
    end

    if FFlagEnableRedeemedFreeTrialShopMenuBadge and next(a1.redeemed) ~= nil then
        return true
    end

    return false
end

local function freeTrialLabel() -- Line: 44; upvalues: Localization (val), LocalizationService (val)
    return Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.InExperienceShop.Label.FreeTrial")
end

local function shopMenuBadgeText(a1) -- Line: 48; upvalues: NotificationsOrchestrator (val), u56 (val)
    local v1 = NotificationsOrchestrator.getActiveForSlot(NotificationsOrchestrator.SlotId.ShopMenuBadge)(a1)
    local v2 = u56(a1)

    if v1 ~= nil and v1.payload.slot == "ShopMenuBadge" and v1.handle == v2 then
        return v1.payload.text
    end

    return nil
end

local function activeHandle() -- Line: 58; upvalues: NotificationsOrchestrator (val), u56 (val)
    local v1 = NotificationsOrchestrator.getActiveForSlot(NotificationsOrchestrator.SlotId.ShopMenuBadge)(false)

    if v1 ~= nil and v1.payload.slot == "ShopMenuBadge" and v1.handle == u56(false) then
        return v1.handle
    end

    return nil
end

local function report(a1) -- Line: 66; upvalues: NotificationsOrchestrator (val), u56 (val)
    local handle
    local v1 = NotificationsOrchestrator.getActiveForSlot(NotificationsOrchestrator.SlotId.ShopMenuBadge)(false)

    if (if v1 == nil then
        nil
    else
        if v1.payload.slot ~= "ShopMenuBadge" then
            nil
        else
            if v1.handle == u56(false) then v1.handle else nil)
        == nil then
        return
    end

    NotificationsOrchestrator.report(NotificationsOrchestrator.SlotId.ShopMenuBadge, handle, a1)
end

local function submitFreeTrialMenuBadge()
    -- Line: 98
    -- upvalues: u53 (ref), getInExperienceShopStore (val), u52 (ref), Signals (val)
    -- upvalues: FFlagEnableActiveFreeTrialShopMenuBadge (val), FFlagEnableRedeemedFreeTrialShopMenuBadge (val)
    -- upvalues: Localization (val), LocalizationService (val), u57 (val), NotificationsOrchestrator (val)
    -- upvalues: FFlagTrialNotificationBadgeOnStudio (val), FStringTrialBadgeLifecycleKey (val)
    -- upvalues: FIntMaxTrialBadgeImpressions (val), FIntTrialBadgeCooldownSeconds (val), shopMenuBadgeText (val)
    local v1 = u53

    if v1 ~= nil then
        return v1
    end

    local u1 = false
    local u4 = getInExperienceShopStore(false)
    u52 = Signals.createEffect(function(a1)
        -- Line: 106
        -- upvalues: u4 (val), u1 (ref), FFlagEnableActiveFreeTrialShopMenuBadge (upval)
        -- upvalues: FFlagEnableRedeemedFreeTrialShopMenuBadge (upval), Localization (upval)
        -- upvalues: LocalizationService (upval), u57 (upval), NotificationsOrchestrator (upval)
        -- upvalues: FFlagTrialNotificationBadgeOnStudio (upval), FStringTrialBadgeLifecycleKey (upval)
        -- upvalues: FIntMaxTrialBadgeImpressions (upval), FIntTrialBadgeCooldownSeconds (upval)
        local v1 = u4.getTrialAvailabilities(a1)

        if not u1 then
            local v2 = if next(v1.available) == nil then
                if not FFlagEnableActiveFreeTrialShopMenuBadge then
                    if not FFlagEnableRedeemedFreeTrialShopMenuBadge then
                        false
                    else
                        not (next(v1.redeemed) == nil)
                else
                    if next(v1.active) == nil then
                        if not FFlagEnableRedeemedFreeTrialShopMenuBadge then
                            false
                        else
                            not (next(v1.redeemed) == nil)
                    else
                        true
            else
                true

            if v2 then
                v2 = Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.InExperienceShop.Label.FreeTrial")
                u1 = true

                u57(
                    NotificationsOrchestrator.submit({
                        priority = 0,
                        source = "GamePassFreeTrial",
                        slotId = NotificationsOrchestrator.SlotId.ShopMenuBadge,
                        enableOnStudio = FFlagTrialNotificationBadgeOnStudio,
                        lifecycleKey = FStringTrialBadgeLifecycleKey,
                        lifecyclePolicy = {
                            frequency = {
                                window = "forever",
                                maxImpressions = FIntMaxTrialBadgeImpressions,
                                cooldownSeconds = FIntTrialBadgeCooldownSeconds,
                            },
                        },
                        slotDisplayPayload = {slot = "ShopMenuBadge", text = v2},
                    })
                )
            end
        end
    end)
    u53 = shopMenuBadgeText

    return shopMenuBadgeText
end

return (setmetatable(
    {
        reportMounted = function() -- Line: 74; upvalues: NotificationsOrchestrator (val), u56 (val)
            local handle
            local v1 = NotificationsOrchestrator.getActiveForSlot(NotificationsOrchestrator.SlotId.ShopMenuBadge)(false)

            if (if v1 == nil then
                nil
            else
                if v1.payload.slot ~= "ShopMenuBadge" then
                    nil
                else
                    if v1.handle == u56(false) then v1.handle else nil)
                == nil then
                return
            end

            NotificationsOrchestrator.report(
                NotificationsOrchestrator.SlotId.ShopMenuBadge,
                handle,
                {type = "mounted"}
            )
        end,
        reportViewed = function() -- Line: 78; upvalues: NotificationsOrchestrator (val), u56 (val)
            local handle
            local v1 = NotificationsOrchestrator.getActiveForSlot(NotificationsOrchestrator.SlotId.ShopMenuBadge)(false)

            if (if v1 == nil then
                nil
            else
                if v1.payload.slot ~= "ShopMenuBadge" then
                    nil
                else
                    if v1.handle == u56(false) then v1.handle else nil)
                == nil then
                return
            end

            NotificationsOrchestrator.report(
                NotificationsOrchestrator.SlotId.ShopMenuBadge,
                handle,
                {type = "viewed"}
            )
        end,
        reportActivated = function() -- Line: 83; upvalues: NotificationsOrchestrator (val), u56 (val)
            local handle

            if not NotificationsOrchestrator.Flags.FFlagEnableNotificationsOrchestratorUnifiedLogging then
                return
            end

            local v1 = NotificationsOrchestrator.getActiveForSlot(NotificationsOrchestrator.SlotId.ShopMenuBadge)(false)

            if (if v1 == nil then
                nil
            else
                if v1.payload.slot ~= "ShopMenuBadge" then
                    nil
                else
                    if v1.handle == u56(false) then v1.handle else nil)
                == nil then
                return
            end

            NotificationsOrchestrator.report(
                NotificationsOrchestrator.SlotId.ShopMenuBadge,
                handle,
                {type = "activated"}
            )
        end,
        dismiss = function() -- Line: 92; upvalues: NotificationsOrchestrator (val), u56 (val)
            local handle
            local v1 = NotificationsOrchestrator.getActiveForSlot(NotificationsOrchestrator.SlotId.ShopMenuBadge)(false)

            if (if v1 == nil then
                nil
            else
                if v1.payload.slot ~= "ShopMenuBadge" then
                    nil
                else
                    if v1.handle == u56(false) then v1.handle else nil)
                == nil then
                return
            end

            NotificationsOrchestrator.report(
                NotificationsOrchestrator.SlotId.ShopMenuBadge,
                handle,
                {type = "dismissed", reason = "activated"}
            )
        end,
    },
    {
        __call = function(a1)
            -- Line: 152
            -- upvalues: u53 (ref), getInExperienceShopStore (val), u52 (ref), Signals (val)
            -- upvalues: FFlagEnableActiveFreeTrialShopMenuBadge (val), FFlagEnableRedeemedFreeTrialShopMenuBadge (val)
            -- upvalues: Localization (val), LocalizationService (val), u57 (val), NotificationsOrchestrator (val)
            -- upvalues: FFlagTrialNotificationBadgeOnStudio (val), FStringTrialBadgeLifecycleKey (val)
            -- upvalues: FIntMaxTrialBadgeImpressions (val), FIntTrialBadgeCooldownSeconds (val)
            -- upvalues: shopMenuBadgeText (val)
            local v1 = u53

            if v1 ~= nil then
                return v1
            end

            local u3 = false
            local u6 = getInExperienceShopStore(false)
            u52 = Signals.createEffect(function(a1)
                -- Line: 106
                -- upvalues: u6 (val), u3 (ref), FFlagEnableActiveFreeTrialShopMenuBadge (upval)
                -- upvalues: FFlagEnableRedeemedFreeTrialShopMenuBadge (upval), Localization (upval)
                -- upvalues: LocalizationService (upval), u57 (upval), NotificationsOrchestrator (upval)
                -- upvalues: FFlagTrialNotificationBadgeOnStudio (upval), FStringTrialBadgeLifecycleKey (upval)
                -- upvalues: FIntMaxTrialBadgeImpressions (upval), FIntTrialBadgeCooldownSeconds (upval)
                local v1 = u6.getTrialAvailabilities(a1)

                if not u3 then
                    local v2 = if next(v1.available) == nil then
                        if not FFlagEnableActiveFreeTrialShopMenuBadge then
                            if not FFlagEnableRedeemedFreeTrialShopMenuBadge then
                                false
                            else
                                not (next(v1.redeemed) == nil)
                        else
                            if next(v1.active) == nil then
                                if not FFlagEnableRedeemedFreeTrialShopMenuBadge then
                                    false
                                else
                                    not (next(v1.redeemed) == nil)
                            else
                                true
                    else
                        true

                    if v2 then
                        v2 = Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.InExperienceShop.Label.FreeTrial")
                        u3 = true

                        u57(
                            NotificationsOrchestrator.submit({
                                priority = 0,
                                source = "GamePassFreeTrial",
                                slotId = NotificationsOrchestrator.SlotId.ShopMenuBadge,
                                enableOnStudio = FFlagTrialNotificationBadgeOnStudio,
                                lifecycleKey = FStringTrialBadgeLifecycleKey,
                                lifecyclePolicy = {
                                    frequency = {
                                        window = "forever",
                                        maxImpressions = FIntMaxTrialBadgeImpressions,
                                        cooldownSeconds = FIntTrialBadgeCooldownSeconds,
                                    },
                                },
                                slotDisplayPayload = {slot = "ShopMenuBadge", text = v2},
                            })
                        )
                    end
                end
            end)
            u53 = shopMenuBadgeText

            return shopMenuBadgeText
        end,
    }
))