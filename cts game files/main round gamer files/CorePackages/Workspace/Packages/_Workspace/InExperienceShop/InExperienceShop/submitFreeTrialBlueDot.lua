-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.submitFreeTrialBlueDot
-- Decompile time: 16.28 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Signals = require(Parent.Signals)
local NotificationsOrchestrator = require(Parent.NotificationsOrchestrator)
local InExperienceOffers = require(Parent.InExperienceOffers)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local GetShopGlobalIconStore = require(InExperienceShop.Stores.GetShopGlobalIconStore)
local FIntMaxTrialBlueDotImpressions = require(InExperienceShop.Flags.FIntMaxTrialBlueDotImpressions)
local FIntMaxRedeemedTrialBlueDotImpressions = require(InExperienceShop.Flags.FIntMaxRedeemedTrialBlueDotImpressions)
local FStringAvailableTrialBlueDotLifecycleKey = require(InExperienceShop.Flags.FStringAvailableTrialBlueDotLifecycleKey)
local FStringRedeemedTrialBlueDotLifecycleKey = require(InExperienceShop.Flags.FStringRedeemedTrialBlueDotLifecycleKey)
local FIntTrialBlueDotCooldownSeconds = require(InExperienceShop.Flags.FIntTrialBlueDotCooldownSeconds)
local FIntRedeemedTrialBlueDotCooldownSeconds = require(InExperienceShop.Flags.FIntRedeemedTrialBlueDotCooldownSeconds)
local FFlagEnableExperienceShopGlobalIcon = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local FFlagTrialNotificationBlueDotOnStudio = require(InExperienceShop.Flags.FFlagTrialNotificationBlueDotOnStudio)
local FFlagEnableActiveFreeTrialBlueDot = require(InExperienceShop.Flags.FFlagEnableActiveFreeTrialBlueDot)
local FFlagEnableRedeemedFreeTrialBlueDot = require(InExperienceShop.Flags.FFlagEnableRedeemedFreeTrialBlueDot)
local hasRedeemedTrialWithinWindow = require(InExperienceShop.Utils.hasRedeemedTrialWithinWindow)

require(InExperienceShop.Types)

local v1 = {
    lifecycleKey = FStringRedeemedTrialBlueDotLifecycleKey,
    maxImpressions = FIntMaxRedeemedTrialBlueDotImpressions,
    cooldownSeconds = FIntRedeemedTrialBlueDotCooldownSeconds,
}
local u71 = {
    available = {
        lifecycleKey = FStringAvailableTrialBlueDotLifecycleKey,
        maxImpressions = FIntMaxTrialBlueDotImpressions,
        cooldownSeconds = FIntTrialBlueDotCooldownSeconds,
    },
    active = v1,
    redeemed = v1,
}

local function asBlueDotSlot(a1) -- Line: 57; types: a1: string
    return a1
end

local function asTrialKind(a1) -- Line: 61; types: a1: string
    return a1
end

local u75 = nil
local u76 = nil
local u79, u80 = Signals.createSignal(nil)
local u81 = nil
local u82 = nil

local function trialKind(a1)
    -- Line: 76
    -- upvalues: FFlagEnableActiveFreeTrialBlueDot (val), FFlagEnableRedeemedFreeTrialBlueDot (val)
    -- upvalues: hasRedeemedTrialWithinWindow (val)
    if FFlagEnableActiveFreeTrialBlueDot and next(a1.active) ~= nil then
        return "active"
    end

    if FFlagEnableRedeemedFreeTrialBlueDot and hasRedeemedTrialWithinWindow(a1.redeemed) then
        return "redeemed"
    end

    if next(a1.available) ~= nil then
        return "available"
    end

    return nil
end

local function chooseSlot(a1)
    -- Line: 93
    -- upvalues: InExperienceOffers (val), FFlagEnableExperienceShopGlobalIcon (val), GetShopGlobalIconStore (val)
    -- upvalues: getInExperienceShopStore (val)
    local v1 = InExperienceOffers.getOffersStore(false).getIsShopAvailable(a1)

    if not FFlagEnableExperienceShopGlobalIcon then
        if v1 then
            return "HamburgerBlueDot"
        end

        return nil
    end

    if GetShopGlobalIconStore(false).getEnabled(a1) then
        return "ShopIconBlueDot"
    end

    local v2 = getInExperienceShopStore(false)

    if not v2.getLoading(a1) and not v2.getGlobalIconBackendEnabled(a1) then
        if v1 then
            return "HamburgerBlueDot"
        end

        return nil
    end

    return nil
end

local function submitBlueDot(a1, a2)
    -- Line: 110
    -- upvalues: NotificationsOrchestrator (val), u71 (val), FFlagTrialNotificationBlueDotOnStudio (val)
    -- types: a1: string, a2: string
    local lifecycle = NotificationsOrchestrator.getSlotConfig(a1).lifecycle
    local visibility = if lifecycle == nil then nil else lifecycle.visibility
    local v1 = if a1 ~= "ShopIconBlueDot" then {slot = "HamburgerBlueDot"} else {slot = "ShopIconBlueDot"}
    local v2 = u71[a2]

    return NotificationsOrchestrator.submit({
        priority = 0,
        source = "GamePassFreeTrialBlueDot",
        slotId = a1,
        lifecycleKey = v2.lifecycleKey,
        lifecyclePolicy = {
            frequency = {
                window = "forever",
                maxImpressions = v2.maxImpressions,
                cooldownSeconds = v2.cooldownSeconds,
            },
            visibility = visibility,
        },
        slotDisplayPayload = v1,
        enableOnStudio = FFlagTrialNotificationBlueDotOnStudio,
    })
end

local function isActiveNotification(a1, a2)
    -- Line: 140
    -- upvalues: u79 (val), NotificationsOrchestrator (val)
    -- types: a1: string
    local v1 = u79(a2)
    local v2 = NotificationsOrchestrator.getActiveForSlot(a1)(a2)
    local v3 = false

    if v1 ~= nil then
        v3 = false

        if v1.slotId == a1 then
            v3 = false

            if v2 ~= nil then
                v3 = false

                if v2.payload.slot == a1 then
                    v3 = v2.handle == v1.handle
                end
            end
        end
    end

    return v3
end

local function activeHandle() -- Line: 150; upvalues: u79 (val), NotificationsOrchestrator (val)
    local v1 = u79(false)

    if v1 ~= nil then
        local slotId = v1.slotId
        local v2 = u79(false)
        local v3 = NotificationsOrchestrator.getActiveForSlot(slotId)(false)
        local v4 = false

        if v2 ~= nil then
            v4 = false

            if v2.slotId == slotId then
                v4 = false

                if v3 ~= nil then
                    v4 = false

                    if v3.payload.slot == slotId then
                        v4 = v3.handle == v2.handle
                    end
                end
            end
        end

        if v4 then
            return v1.handle
        end
    end

    return nil
end

local function isTrialBlueDotShowing(a1) -- Line: 159; upvalues: u79 (val), NotificationsOrchestrator (val)
    local v1 = u79(a1)

    if v1 == nil then
        return false
    end

    local slotId = v1.slotId
    local v2 = u79(a1)
    local v3 = NotificationsOrchestrator.getActiveForSlot(slotId)(a1)
    local v4 = false

    if v2 ~= nil then
        v4 = false

        if v2.slotId == slotId then
            v4 = false

            if v3 ~= nil then
                v4 = false

                if v3.payload.slot == slotId then
                    v4 = v3.handle == v2.handle
                end
            end
        end
    end

    return v4
end

local function isShowingOnSlot(a1, a2)
    -- Line: 167
    -- upvalues: u79 (val), NotificationsOrchestrator (val)
    -- types: a1: string
    local v1 = u79(a2)
    local v2 = NotificationsOrchestrator.getActiveForSlot(a1)(a2)
    local v3 = false

    if v1 ~= nil then
        v3 = false

        if v1.slotId == a1 then
            v3 = false

            if v2 ~= nil then
                v3 = false

                if v2.payload.slot == a1 then
                    v3 = v2.handle == v1.handle
                end
            end
        end
    end

    return v3
end

local function report(a1) -- Line: 179; upvalues: u79 (val), NotificationsOrchestrator (val), u81 (ref), u82 (ref)
    local handle
    local v1 = u79(false)
    local v2 = u79(false)

    if v2 == nil then
        handle = nil
    else
        local slotId = v2.slotId
        local v3 = u79(false)
        local v4 = NotificationsOrchestrator.getActiveForSlot(slotId)(false)
        local v5 = false

        if v3 ~= nil then
            v5 = false

            if v3.slotId == slotId then
                v5 = false

                if v4 ~= nil then
                    v5 = false

                    if v4.payload.slot == slotId then
                        v5 = v4.handle == v3.handle
                    end
                end
            end
        end

        handle = if v5 then v2.handle else nil
    end

    if v1 ~= nil and handle ~= nil then
        if a1.type == "mounted" then
            if u81 == handle then
                return
            end

            u81 = handle
            NotificationsOrchestrator.report(v1.slotId, handle, a1)

            return
        end

        if a1.type == "viewed" then
            if u82 == handle then
                return
            end

            u82 = handle
        end

        NotificationsOrchestrator.report(v1.slotId, handle, a1)
    end
end

local u96 = false

local function submitFreeTrialBlueDot()
    -- Line: 230
    -- upvalues: u76 (ref), getInExperienceShopStore (val), u75 (ref), Signals (val), u96 (ref)
    -- upvalues: FFlagEnableActiveFreeTrialBlueDot (val), FFlagEnableRedeemedFreeTrialBlueDot (val)
    -- upvalues: hasRedeemedTrialWithinWindow (val), chooseSlot (val), u80 (val), submitBlueDot (val)
    -- upvalues: isTrialBlueDotShowing (val)
    local v1 = u76

    if v1 ~= nil then
        return v1
    end

    local u1 = false
    local u4 = getInExperienceShopStore(false)
    u75 = Signals.createEffect(function(a1)
        -- Line: 238
        -- upvalues: u4 (val), u96 (upval), u1 (ref), FFlagEnableActiveFreeTrialBlueDot (upval)
        -- upvalues: FFlagEnableRedeemedFreeTrialBlueDot (upval), hasRedeemedTrialWithinWindow (upval)
        -- upvalues: chooseSlot (upval), u80 (upval), submitBlueDot (upval)
        local v1 = u4.getTrialAvailabilities(a1)

        if not u96 and not u1 then
            local v2

            if (if not FFlagEnableActiveFreeTrialBlueDot then
                if not FFlagEnableRedeemedFreeTrialBlueDot then
                    if next(v1.available) == nil then nil else "available"
                else
                    if not hasRedeemedTrialWithinWindow(v1.redeemed) then
                        if next(v1.available) == nil then nil else "available"
                    else
                        "redeemed"
            else
                if next(v1.active) == nil then
                    if not FFlagEnableRedeemedFreeTrialBlueDot then
                        if next(v1.available) == nil then nil else "available"
                    else
                        if not hasRedeemedTrialWithinWindow(v1.redeemed) then
                            if next(v1.available) == nil then nil else "available"
                        else
                            "redeemed"
                else
                    "active")
                == nil then
                return
            end

            local v3 = chooseSlot(a1)

            if v3 == nil then
                return
            end

            u1 = true
            local v4 = v3

            u80({slotId = v4, handle = submitBlueDot(v4, v2)})
        end
    end)
    u76 = isTrialBlueDotShowing

    return isTrialBlueDotShowing
end

return (setmetatable(
    {
        reportMounted = function() -- Line: 199; upvalues: report (val)
            report({type = "mounted"})
        end,
        reportViewed = function() -- Line: 203; upvalues: report (val)
            report({type = "viewed"})
        end,
        reportActivated = function() -- Line: 208; upvalues: NotificationsOrchestrator (val), report (val)
            if not NotificationsOrchestrator.Flags.FFlagEnableNotificationsOrchestratorUnifiedLogging then
                return
            end

            report({type = "activated"})
        end,
        dismiss = function() -- Line: 222; upvalues: u96 (ref), report (val)
            u96 = true
            report({type = "dismissed", reason = "activated"})
        end,
        isHamburgerBlueDotShowing = function(a1) -- Line: 171; upvalues: u79 (val), NotificationsOrchestrator (val)
            local v1 = u79(a1)
            local v2 = NotificationsOrchestrator.getActiveForSlot("HamburgerBlueDot")(a1)
            local v3 = false

            if v1 ~= nil then
                v3 = false

                if v1.slotId == "HamburgerBlueDot" then
                    v3 = false

                    if v2 ~= nil then
                        v3 = false

                        if v2.payload.slot == "HamburgerBlueDot" then
                            v3 = v2.handle == v1.handle
                        end
                    end
                end
            end

            return v3
        end,
        isShopIconBlueDotShowing = function(a1) -- Line: 175; upvalues: u79 (val), NotificationsOrchestrator (val)
            local v1 = u79(a1)
            local v2 = NotificationsOrchestrator.getActiveForSlot("ShopIconBlueDot")(a1)
            local v3 = false

            if v1 ~= nil then
                v3 = false

                if v1.slotId == "ShopIconBlueDot" then
                    v3 = false

                    if v2 ~= nil then
                        v3 = false

                        if v2.payload.slot == "ShopIconBlueDot" then
                            v3 = v2.handle == v1.handle
                        end
                    end
                end
            end

            return v3
        end,
    },
    {
        __call = function(a1)
            -- Line: 272
            -- upvalues: u76 (ref), getInExperienceShopStore (val), u75 (ref), Signals (val), u96 (ref)
            -- upvalues: FFlagEnableActiveFreeTrialBlueDot (val), FFlagEnableRedeemedFreeTrialBlueDot (val)
            -- upvalues: hasRedeemedTrialWithinWindow (val), chooseSlot (val), u80 (val), submitBlueDot (val)
            -- upvalues: isTrialBlueDotShowing (val)
            local v1 = u76

            if v1 ~= nil then
                return v1
            end

            local u3 = false
            local u6 = getInExperienceShopStore(false)
            u75 = Signals.createEffect(function(a1)
                -- Line: 238
                -- upvalues: u6 (val), u96 (upval), u3 (ref), FFlagEnableActiveFreeTrialBlueDot (upval)
                -- upvalues: FFlagEnableRedeemedFreeTrialBlueDot (upval), hasRedeemedTrialWithinWindow (upval)
                -- upvalues: chooseSlot (upval), u80 (upval), submitBlueDot (upval)
                local v1 = u6.getTrialAvailabilities(a1)

                if not u96 and not u3 then
                    local v2

                    if (if not FFlagEnableActiveFreeTrialBlueDot then
                        if not FFlagEnableRedeemedFreeTrialBlueDot then
                            if next(v1.available) == nil then nil else "available"
                        else
                            if not hasRedeemedTrialWithinWindow(v1.redeemed) then
                                if next(v1.available) == nil then nil else "available"
                            else
                                "redeemed"
                    else
                        if next(v1.active) == nil then
                            if not FFlagEnableRedeemedFreeTrialBlueDot then
                                if next(v1.available) == nil then nil else "available"
                            else
                                if not hasRedeemedTrialWithinWindow(v1.redeemed) then
                                    if next(v1.available) == nil then nil else "available"
                                else
                                    "redeemed"
                        else
                            "active")
                        == nil then
                        return
                    end

                    local v3 = chooseSlot(a1)

                    if v3 == nil then
                        return
                    end

                    u3 = true
                    local v4 = v3

                    u80({slotId = v4, handle = submitBlueDot(v4, v2)})
                end
            end)
            u76 = isTrialBlueDotShowing

            return isTrialBlueDotShowing
        end,
    }
))