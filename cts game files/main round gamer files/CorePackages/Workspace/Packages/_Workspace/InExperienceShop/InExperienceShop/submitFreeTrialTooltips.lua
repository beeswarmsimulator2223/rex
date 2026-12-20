-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.submitFreeTrialTooltips
-- Decompile time: 26.20 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Signals = require(Parent.Signals)
local NotificationsOrchestrator = require(Parent.NotificationsOrchestrator)
local MarketplaceUnifiedItemType = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedItemType
local InExperienceOffers = require(Parent.InExperienceOffers)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local GetShopGlobalIconStore = require(InExperienceShop.Stores.GetShopGlobalIconStore)
local FFlagEnableExperienceShopGlobalIcon = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local hasRedeemedTrialWithinWindow = require(InExperienceShop.Utils.hasRedeemedTrialWithinWindow)

require(InExperienceShop.Types)

local v1 = game:DefineFastInt("MaxTrialAvailableTooltipImpressions", 5)
local v2 = game:DefineFastString("TrialAvailableTooltipLifecycleKey", "trial-available-tooltip")
local v3 = game:DefineFastInt("TrialAvailableTooltipCooldownSeconds", 86400)
local v4 = game:DefineFastInt("TrialAvailableTooltipDelayMs", 500)
local v5 = game:DefineFastInt("TrialAvailableTooltipDurationMs", 7000)
local FFlagEnableRedeemedFreeTrialTooltip = require(InExperienceShop.Flags.FFlagEnableRedeemedFreeTrialTooltip)
local FFlagEnableActiveFreeTrialTooltip = require(InExperienceShop.Flags.FFlagEnableActiveFreeTrialTooltip)
local u82 = game:DefineFastFlag("TrialNotificationTooltipOnStudio", false)
local v6 = game:DefineFastInt("MaxRecentlyRedeemedTooltipImpressions", 5)
local v7 = game:DefineFastString("TrialRecentlyRedeemedTooltipLifecycleKey", "trial-recently-redeemed-tooltip")
local v8 = game:DefineFastInt("RecentlyRedeemedTooltipCooldownSeconds", 86400)
local v9 = game:DefineFastInt("TrialRecentlyRedeemedTooltipDelayMs", 500)
local v10 = game:DefineFastInt("TrialRecentlyRedeemedTooltipDurationMs", 7000)
local u113 = {
    titleKey = "Feature.InExperienceShop.Label.HaveTrial",
    actionTextKey = "Feature.InExperienceShop.Label.TryNow",
    source = "GamePassTrialAvailableTooltip",
    action = "openShop",
    lifecycleKey = v2,
    maxImpressions = v1,
    cooldownSeconds = v3,
    delayMs = v4,
    durationMs = v5,
}
local u114 = {
    titleKey = "Feature.InExperienceShop.Tooltip.RecentlyRedeemed",
    actionTextKey = "Feature.InExperienceShop.Label.BuyGamePass",
    source = "GamePassTrialRecentlyRedeemedTooltip",
    action = "promptGamePassPurchase",
    lifecycleKey = v7,
    maxImpressions = v6,
    cooldownSeconds = v8,
    delayMs = v9,
    durationMs = v10,
}

local function asTooltipSlot(a1) -- Line: 91; types: a1: string
    return a1
end

local u116 = nil
local u117 = nil
local u118 = nil
local u121, u122 = Signals.createSignal(nil)
local u123 = nil
local u124 = nil
local u125 = 0
local u126 = 0
local u127 = "openShop"
local u128 = nil

local function hasAvailableTrial(a1) -- Line: 115
    local v1
    _, v1 = next(a1.available)

    return v1 == true
end

local function hasActiveTrial(a1) -- Line: 120
    local v1
    _, v1 = next(a1.active)

    return v1 == true
end

local function firstRedeemedGamePassId(a1) -- Line: 125; upvalues: hasRedeemedTrialWithinWindow (val)
    for i, j in a1.redeemed do
        if hasRedeemedTrialWithinWindow({[i] = j}) then
            return j.gamePassId
        end
    end

    return nil
end

local function firstActiveGamePassId(a1) -- Line: 134
    local v1, v2 = next(a1.active)

    if v2 ~= true then
        return nil
    end

    return v1
end

local function selectCampaign(a1)
    -- Line: 142
    -- upvalues: FFlagEnableActiveFreeTrialTooltip (val), u114 (val), FFlagEnableRedeemedFreeTrialTooltip (val)
    -- upvalues: hasRedeemedTrialWithinWindow (val), u113 (val)
    local v1

    if FFlagEnableActiveFreeTrialTooltip then
        _, v1 = next(a1.active)

        if v1 == true then
            return u114
        end
    end

    if FFlagEnableRedeemedFreeTrialTooltip and hasRedeemedTrialWithinWindow(a1.redeemed) then
        return u114
    end

    _, v1 = next(a1.available)

    if v1 == true then
        return u113
    end

    return nil
end

local function chooseSlot(a1)
    -- Line: 158
    -- upvalues: InExperienceOffers (val), FFlagEnableExperienceShopGlobalIcon (val), GetShopGlobalIconStore (val)
    -- upvalues: getInExperienceShopStore (val)
    local v1 = InExperienceOffers.getOffersStore(false).getIsShopAvailable(a1)

    if not FFlagEnableExperienceShopGlobalIcon then
        if v1 then
            return "EducationTooltipOnHamburger"
        end

        return nil
    end

    if GetShopGlobalIconStore(false).getEnabled(a1) then
        return "EducationTooltipOnShopIcon"
    end

    local v2 = getInExperienceShopStore(false)

    if not v2.getLoading(a1) and not v2.getGlobalIconBackendEnabled(a1) then
        if v1 then
            return "EducationTooltipOnHamburger"
        end

        return nil
    end

    return nil
end

local function submitTooltip(a1, a2, a3)
    -- Line: 175
    -- upvalues: MarketplaceUnifiedItemType (val), u82 (val), NotificationsOrchestrator (val)
    -- types: a1: string, a2: table, a3: string?
    local v1 = if a1 ~= "EducationTooltipOnShopIcon" then
        {
            slot = "EducationTooltipOnHamburger",
            title = a2.titleKey,
            actionText = a2.actionTextKey,
        }
    else
        {
            slot = "EducationTooltipOnShopIcon",
            title = a2.titleKey,
            actionText = a2.actionTextKey,
        }
    local v2 = {
        priority = 0,
        slotId = a1,
        lifecycleKey = a2.lifecycleKey,
        lifecyclePolicy = {
            frequency = {
                window = "forever",
                maxImpressions = a2.maxImpressions,
                cooldownSeconds = a2.cooldownSeconds,
            },
            visibility = {delayMs = a2.delayMs, autoDismissAfterMs = a2.durationMs},
        },
        source = a2.source,
        slotDisplayPayload = v1,
        itemId = a3,
        itemType = if a3 == nil then nil else MarketplaceUnifiedItemType.GAME_PASS,
    }

    if u82 then
        v2.enableOnStudio = true
    end

    v2.suppressWhileInExperienceShopOpen = true

    return NotificationsOrchestrator.submit(v2)
end

local function readActiveTooltip(a1, a2)
    -- Line: 219
    -- upvalues: NotificationsOrchestrator (val), u121 (val), u125 (ref), u126 (ref), u127 (ref), u128 (ref)
    -- types: a1: string
    local v1 = NotificationsOrchestrator.getActiveForSlot(a1)(a2)
    local v2 = u121(a2)

    if v1 ~= nil and v1.handle == v2 and v1.payload.slot == a1 then
        local payload = v1.payload
        return {
            slot = a1,
            title = payload.title or "",
            actionText = payload.actionText or "",
            delayMs = u125,
            durationMs = u126,
            action = u127,
            gamePassId = u128,
        }
    end

    return nil
end

local function activeHandle() -- Line: 238; upvalues: u118 (ref), readActiveTooltip (val), u121 (val)
    local v1 = u118

    if v1 ~= nil and readActiveTooltip(v1, false) ~= nil then
        return u121(false)
    end

    return nil
end

local function isTrialTooltipShowing(a1) -- Line: 249; upvalues: u118 (ref), u121 (val), readActiveTooltip (val)
    local v1 = u118

    if v1 ~= nil then
        return readActiveTooltip(v1, a1) ~= nil
    end

    u121(a1)

    return false
end

local function isShowingOnSlot(a1, a2)
    -- Line: 269
    -- upvalues: readActiveTooltip (val), u118 (ref)
    -- types: a1: string
    local v1 = readActiveTooltip(a1, a2) ~= nil
    local v2 = false

    if u118 == a1 then
        v2 = v1
    end

    return v2
end

local function report(a1)
    -- Line: 282
    -- upvalues: u118 (ref), readActiveTooltip (val), u121 (val), u123 (ref), u124 (ref)
    -- upvalues: NotificationsOrchestrator (val)
    local v1 = u118
    local v2 = u118
    local v3 = if v2 == nil then
        nil
    else
        if readActiveTooltip(v2, false) ~= nil then u121(false) else nil

    if v1 ~= nil and v3 ~= nil then
        if a1.type == "mounted" then
            if u123 == v3 then
                return
            end

            u123 = v3
            NotificationsOrchestrator.report(v1, v3, a1)

            return
        end

        if a1.type == "viewed" then
            if u124 == v3 then
                return
            end

            u124 = v3
        end

        NotificationsOrchestrator.report(v1, v3, a1)
    end
end

local u147 = false

local function submitFreeTrialTooltips()
    -- Line: 336
    -- upvalues: u117 (ref), getInExperienceShopStore (val), u116 (ref), Signals (val)
    -- upvalues: FFlagEnableActiveFreeTrialTooltip (val), u114 (val), FFlagEnableRedeemedFreeTrialTooltip (val)
    -- upvalues: hasRedeemedTrialWithinWindow (val), u113 (val), u147 (ref), chooseSlot (val), u118 (ref), u125 (ref)
    -- upvalues: u126 (ref), u127 (ref), u128 (ref), firstRedeemedGamePassId (val), u122 (val), submitTooltip (val)
    -- upvalues: isTrialTooltipShowing (val)
    local v1 = u117

    if v1 ~= nil then
        return v1
    end

    local u1 = false
    local u4 = getInExperienceShopStore(false)
    u116 = Signals.createEffect(function(a1)
        -- Line: 344
        -- upvalues: u4 (val), FFlagEnableActiveFreeTrialTooltip (upval), u114 (upval)
        -- upvalues: FFlagEnableRedeemedFreeTrialTooltip (upval), hasRedeemedTrialWithinWindow (upval), u113 (upval)
        -- upvalues: u147 (upval), u1 (ref), chooseSlot (upval), u118 (upval), u125 (upval), u126 (upval), u127 (upval)
        -- upvalues: u128 (upval), firstRedeemedGamePassId (upval), u122 (upval), submitTooltip (upval)
        local v1, v2
        local v3 = u4.getTrialAvailabilities(a1)

        if FFlagEnableActiveFreeTrialTooltip then
            _, v2 = next(v3.active)

            if v2 == true then
                v1 = u114
            elseif not FFlagEnableRedeemedFreeTrialTooltip or not hasRedeemedTrialWithinWindow(v3.redeemed) then
                _, v2 = next(v3.available)
                v1 = if not (v2 == true) then nil else u113
            else
                v1 = u114
            end
        elseif not FFlagEnableRedeemedFreeTrialTooltip or not hasRedeemedTrialWithinWindow(v3.redeemed) then
            _, v2 = next(v3.available)
            v1 = if not (v2 == true) then nil else u113
        else
            v1 = u114
        end

        if not u147 and not u1 and v1 ~= nil then
            local v4 = chooseSlot(a1)

            if v4 == nil then
                return
            end

            u1 = true
            local v5 = v4
            u118 = v5
            u125 = v1.delayMs
            u126 = v1.durationMs
            u127 = v1.action

            if v1.action ~= "promptGamePassPurchase" then
                v2 = nil
            elseif not FFlagEnableActiveFreeTrialTooltip then
                v2 = firstRedeemedGamePassId(v3)
            else
                local v6
                _, v6 = next(v3.active)
                local v7 = v6 == true

                if not v7 then
                    v2 = firstRedeemedGamePassId(v3)
                else
                    local v8
                    v7, v8 = next(v3.active)
                    v2 = if v8 == true then v7 else nil
                end
            end

            u122(submitTooltip(v5, v1, v2))
        end
    end)
    u117 = isTrialTooltipShowing

    return isTrialTooltipShowing
end

return (setmetatable(
    {
        reportMounted = function() -- Line: 302; upvalues: report (val)
            report({type = "mounted"})
        end,
        reportViewed = function() -- Line: 306; upvalues: report (val)
            report({type = "viewed"})
        end,
        reportActivated = function() -- Line: 310; upvalues: report (val)
            report({type = "activated"})
        end,
        dismiss = function(a1) -- Line: 323; upvalues: u147 (ref), report (val)
            u147 = true
            report({type = "dismissed", reason = if a1 == nil then "activated" else a1})
        end,
        getActiveTooltip = function(a1) -- Line: 258; upvalues: u118 (ref), u121 (val), readActiveTooltip (val)
            local v1 = u118

            if v1 ~= nil then
                return (readActiveTooltip(v1, a1))
            end

            u121(a1)

            return nil
        end,
        isHamburgerTooltipShowing = function(a1) -- Line: 274; upvalues: readActiveTooltip (val), u118 (ref)
            local v1 = readActiveTooltip("EducationTooltipOnHamburger", a1) ~= nil
            local v2 = false

            if u118 == "EducationTooltipOnHamburger" then
                v2 = v1
            end

            return v2
        end,
        isShopIconTooltipShowing = function(a1) -- Line: 278; upvalues: readActiveTooltip (val), u118 (ref)
            local v1 = readActiveTooltip("EducationTooltipOnShopIcon", a1) ~= nil
            local v2 = false

            if u118 == "EducationTooltipOnShopIcon" then
                v2 = v1
            end

            return v2
        end,
    },
    {
        __call = function(a1)
            -- Line: 384
            -- upvalues: u117 (ref), getInExperienceShopStore (val), u116 (ref), Signals (val)
            -- upvalues: FFlagEnableActiveFreeTrialTooltip (val), u114 (val), FFlagEnableRedeemedFreeTrialTooltip (val)
            -- upvalues: hasRedeemedTrialWithinWindow (val), u113 (val), u147 (ref), chooseSlot (val), u118 (ref)
            -- upvalues: u125 (ref), u126 (ref), u127 (ref), u128 (ref), firstRedeemedGamePassId (val), u122 (val)
            -- upvalues: submitTooltip (val), isTrialTooltipShowing (val)
            local v1 = u117

            if v1 ~= nil then
                return v1
            end

            local u3 = false
            local u6 = getInExperienceShopStore(false)
            u116 = Signals.createEffect(function(a1)
                -- Line: 344
                -- upvalues: u6 (val), FFlagEnableActiveFreeTrialTooltip (upval), u114 (upval)
                -- upvalues: FFlagEnableRedeemedFreeTrialTooltip (upval), hasRedeemedTrialWithinWindow (upval)
                -- upvalues: u113 (upval), u147 (upval), u3 (ref), chooseSlot (upval), u118 (upval), u125 (upval)
                -- upvalues: u126 (upval), u127 (upval), u128 (upval), firstRedeemedGamePassId (upval), u122 (upval)
                -- upvalues: submitTooltip (upval)
                local v1, v2
                local v3 = u6.getTrialAvailabilities(a1)

                if FFlagEnableActiveFreeTrialTooltip then
                    _, v2 = next(v3.active)

                    if v2 == true then
                        v1 = u114
                    elseif not FFlagEnableRedeemedFreeTrialTooltip
                        or not hasRedeemedTrialWithinWindow(v3.redeemed) then
                        _, v2 = next(v3.available)
                        v1 = if not (v2 == true) then nil else u113
                    else
                        v1 = u114
                    end
                elseif not FFlagEnableRedeemedFreeTrialTooltip
                    or not hasRedeemedTrialWithinWindow(v3.redeemed) then
                    _, v2 = next(v3.available)
                    v1 = if not (v2 == true) then nil else u113
                else
                    v1 = u114
                end

                if not u147 and not u3 and v1 ~= nil then
                    local v4 = chooseSlot(a1)

                    if v4 == nil then
                        return
                    end

                    u3 = true
                    local v5 = v4
                    u118 = v5
                    u125 = v1.delayMs
                    u126 = v1.durationMs
                    u127 = v1.action

                    if v1.action ~= "promptGamePassPurchase" then
                        v2 = nil
                    elseif not FFlagEnableActiveFreeTrialTooltip then
                        v2 = firstRedeemedGamePassId(v3)
                    else
                        local v6
                        _, v6 = next(v3.active)
                        local v7 = v6 == true

                        if not v7 then
                            v2 = firstRedeemedGamePassId(v3)
                        else
                            local v8
                            v7, v8 = next(v3.active)
                            v2 = if v8 == true then v7 else nil
                        end
                    end

                    u122(submitTooltip(v5, v1, v2))
                end
            end)
            u117 = isTrialTooltipShowing

            return isTrialTooltipShowing
        end,
    }
))