-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.submitFreeTrialTopBarChip
-- Decompile time: 58.59 ms

local u71, u72, u73, u74
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Signals = require(Parent.Signals)
local NotificationsOrchestrator = require(Parent.NotificationsOrchestrator)
local MarketplaceUnifiedItemType = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedItemType
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local FFlagEnableNotificationsBuyModalSurface = require(InExperienceShop.Flags.FFlagEnableNotificationsBuyModalSurface)
local FFlagFreeTrialChipBuyAnimation = require(InExperienceShop.Flags.FFlagFreeTrialChipBuyAnimation)
local FFlagTrialNotificationTopBarChipOnStudio = require(InExperienceShop.Flags.FFlagTrialNotificationTopBarChipOnStudio)
local FIntFreeTrialUpsellTimerSecs = require(InExperienceShop.Flags.FIntFreeTrialUpsellTimerSecs)
local FIntFreeTrialUpsellAutoDismissAfterSecs = require(InExperienceShop.Flags.FIntFreeTrialUpsellAutoDismissAfterSecs)
local FreeTrialTopBarChip = NotificationsOrchestrator.SlotId.FreeTrialTopBarChip
local u43 = nil
local u44 = false
local u45 = nil
local u46 = nil
local u49, u50 = Signals.createSignal(nil)
local active, active_2 = Signals.createSignal("active")

if not FFlagFreeTrialChipBuyAnimation then
    function u71(a1) -- Line: 49
        return false
    end

    function u72(a1) -- Line: 52
    end

    function u73(a1) -- Line: 53
        return nil
    end

    function u74(a1) -- Line: 56
    end
else
    local v1, v2 = Signals.createSignal(false)
    u71 = v1
    u72 = v2
    v1, v2 = Signals.createSignal(nil)
    u73 = v1
    u74 = v2
end

local u75 = nil
local u76 = nil
local u77 = 0
local u78 = nil
local u79 = nil
local u80 = nil

local function cancelUpsellTimer() -- Line: 66; upvalues: u75 (ref)
    local v1 = u75

    if v1 ~= nil then
        task.cancel(v1)

        u75 = nil
    end
end

local function cancelBuyDismissTimer() -- Line: 74; upvalues: u76 (ref)
    local v1 = u76

    if v1 ~= nil then
        task.cancel(v1)

        u76 = nil
    end
end

local function isChipShowing(a1)
    -- Line: 82
    -- upvalues: u49 (val), NotificationsOrchestrator (val), FreeTrialTopBarChip (val)
    local v1 = u49(a1)

    if v1 == nil then
        return false
    end

    local v2 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(a1)
    local v3 = false

    if v2 ~= nil then
        v3 = false

        if v2.payload.slot == "FreeTrialTopBarChip" then
            v3 = v2.handle == v1
        end
    end

    return v3
end

local function chipImage(a1)
    -- Line: 101
    -- upvalues: u49 (val), NotificationsOrchestrator (val), FreeTrialTopBarChip (val)
    -- upvalues: FFlagFreeTrialChipBuyAnimation (val), u71 (ref), u73 (ref)
    local v1
    local v2 = u49(a1)

    if v2 ~= nil then
        local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(a1)
        v1 = false

        if v3 ~= nil then
            v1 = false

            if v3.payload.slot == "FreeTrialTopBarChip" then
                v1 = v3.handle == v2
            end
        end
    else
        v1 = false
    end

    if not v1 then
        if FFlagFreeTrialChipBuyAnimation and u71(a1) then
            return u73(a1)
        end

        return nil
    end

    v1 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(a1)

    if v1 ~= nil and v1.payload.slot == "FreeTrialTopBarChip" then
        return v1.payload.image
    end

    return nil
end

local function report(a1)
    -- Line: 131
    -- upvalues: u49 (val), NotificationsOrchestrator (val), FreeTrialTopBarChip (val), u45 (ref), u46 (ref)
    local v1
    local v2 = u49(false)

    if v2 ~= nil then
        local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
        v1 = false

        if v3 ~= nil then
            v1 = false

            if v3.payload.slot == "FreeTrialTopBarChip" then
                v1 = v3.handle == v2
            end
        end
    else
        v1 = false
    end

    if not v1 then
        return
    end

    v1 = u49(false)

    if v1 == nil then
        return
    end

    if a1.type == "mounted" then
        if u45 == v1 then
            return
        end

        u45 = v1
        NotificationsOrchestrator.report(FreeTrialTopBarChip, v1, a1)

        return
    end

    if a1.type == "viewed" then
        if u46 == v1 then
            return
        end

        u46 = v1
    end

    NotificationsOrchestrator.report(FreeTrialTopBarChip, v1, a1)
end

local function dismissActiveForPurchasedGamePass(a1, a2)
    -- Line: 177
    -- upvalues: u80 (ref), active (val), u78 (ref), u77 (ref), FFlagFreeTrialChipBuyAnimation (val), u72 (ref)
    -- upvalues: u49 (val), NotificationsOrchestrator (val), FreeTrialTopBarChip (val), u75 (ref), report (val)
    -- types: a1: string, a2: boolean
    if a2 and u80 == a1 and active(false) == "active" then
        local v1

        if u78 ~= nil and u78 == u77 then
            u78 = nil
            u77 = u77 + 1

            if FFlagFreeTrialChipBuyAnimation then
                u72(false)
            end

            return
        end

        local v2 = u49(false)

        if v2 ~= nil then
            local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
            v1 = false

            if v3 ~= nil then
                v1 = false

                if v3.payload.slot == "FreeTrialTopBarChip" then
                    v1 = v3.handle == v2
                end
            end
        else
            v1 = false
        end

        if not v1 then
            return
        end

        v1 = u75

        if v1 ~= nil then
            task.cancel(v1)

            u75 = nil
        end

        if FFlagFreeTrialChipBuyAnimation then
            u72(false)
        end

        report({type = "dismissed", reason = "other"})
    end
end

local function buyAutoDismissAfterMs() -- Line: 200; upvalues: FIntFreeTrialUpsellAutoDismissAfterSecs (val)
    if FIntFreeTrialUpsellAutoDismissAfterSecs <= 0 then
        return nil
    end

    return FIntFreeTrialUpsellAutoDismissAfterSecs * 1000
end

local function scheduleBuyAutoDismiss(a1)
    -- Line: 208
    -- upvalues: u76 (ref), FIntFreeTrialUpsellAutoDismissAfterSecs (val), u49 (val), NotificationsOrchestrator (val)
    -- upvalues: FreeTrialTopBarChip (val), report (val)
    -- types: a1: string
    local v1 = u76

    if v1 ~= nil then
        task.cancel(v1)

        u76 = nil
    end

    if FIntFreeTrialUpsellAutoDismissAfterSecs <= 0 then
        return
    end

    u76 = task.delay(
        FIntFreeTrialUpsellAutoDismissAfterSecs,
        function()
            -- Line: 214
            -- upvalues: u76 (upval), u49 (upval), a1 (val), NotificationsOrchestrator (upval)
            -- upvalues: FreeTrialTopBarChip (upval), report (upval)
            u76 = nil
            local v1 = u49(false)

            if v1 == a1 then
                local v2 = u49(false)

                if v2 ~= nil then
                    local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                    v1 = false

                    if v3 ~= nil then
                        v1 = false

                        if v3.payload.slot == "FreeTrialTopBarChip" then
                            v1 = v3.handle == v2
                        end
                    end
                else
                    v1 = false
                end

                if v1 then
                    report({type = "dismissed", reason = "timeout"})
                end
            end
        end
    )
end

local function submitNotification(a1, a2)
    -- Line: 222
    -- upvalues: getInExperienceShopStore (val), NotificationsOrchestrator (val), FreeTrialTopBarChip (val)
    -- upvalues: active_2 (val), u80 (ref), u79 (ref), FIntFreeTrialUpsellAutoDismissAfterSecs (val)
    -- upvalues: FFlagTrialNotificationTopBarChipOnStudio (val), MarketplaceUnifiedItemType (val), u50 (val)
    -- types: a1: string, a2: table
    if not getInExperienceShopStore(false).getNotificationFreeTrialTopBarChip(false) then
        NotificationsOrchestrator.report(
            FreeTrialTopBarChip,
            if a1 ~= "upsell" then "free-trial-top-bar-chip" else "free-trial-top-bar-upsell-chip",
            {type = "suppressed"}
        )
        return nil
    end

    active_2(a1)

    if a1 == "active" then
        u80 = a2.gamePassId
    end

    u79 = if a1 ~= "upsell" then nil else a2.gamePassId
    local v1 = if a1 ~= "upsell" then
        nil
    else
        if not (FIntFreeTrialUpsellAutoDismissAfterSecs <= 0) then
            FIntFreeTrialUpsellAutoDismissAfterSecs * 1000
        else
            nil
    local v2 = NotificationsOrchestrator.submit({
        priority = 0,
        slotId = FreeTrialTopBarChip,
        enableOnStudio = FFlagTrialNotificationTopBarChipOnStudio,
        lifecycleKey = if a1 ~= "upsell" then "free-trial-top-bar-chip" else "free-trial-top-bar-upsell-chip",
        lifecyclePolicy = {frequency = {}, visibility = if v1 == nil then nil else {autoDismissAfterMs = v1}},
        source = if a1 ~= "upsell" then "GamePassFreeTrialActiveTopBarChip" else "GamePassFreeTrialUpsellTopBarChip",
        itemId = a2.gamePassId,
        itemType = MarketplaceUnifiedItemType.GAME_PASS,
        slotDisplayPayload = {
            slot = "FreeTrialTopBarChip",
            image = if a2.image == "" then nil else a2.image,
        },
    })

    u50(v2)

    return v2
end

local function submitUpsell(a1)
    -- Line: 266
    -- upvalues: submitNotification (val), u76 (ref), FIntFreeTrialUpsellAutoDismissAfterSecs (val), u49 (val)
    -- upvalues: NotificationsOrchestrator (val), FreeTrialTopBarChip (val), report (val)
    -- types: a1: table
    local u4 = submitNotification("upsell", a1)

    if u4 ~= nil then
        local v1 = u76

        if v1 ~= nil then
            task.cancel(v1)

            u76 = nil
        end

        if FIntFreeTrialUpsellAutoDismissAfterSecs <= 0 then
            return
        end

        u76 = task.delay(
            FIntFreeTrialUpsellAutoDismissAfterSecs,
            function()
                -- Line: 214
                -- upvalues: u76 (upval), u49 (upval), u4 (val), NotificationsOrchestrator (upval)
                -- upvalues: FreeTrialTopBarChip (upval), report (upval)
                u76 = nil
                local v1 = u49(false)

                if v1 == u4 then
                    local v2 = u49(false)

                    if v2 ~= nil then
                        local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                        v1 = false

                        if v3 ~= nil then
                            v1 = false

                            if v3.payload.slot == "FreeTrialTopBarChip" then
                                v1 = v3.handle == v2
                            end
                        end
                    else
                        v1 = false
                    end

                    if v1 then
                        report({type = "dismissed", reason = "timeout"})
                    end
                end
            end
        )
    end
end

local function scheduleUpsellTimer(a1, a2)
    -- Line: 298
    -- upvalues: u75 (ref), u77 (ref), FIntFreeTrialUpsellTimerSecs (val), u49 (val), NotificationsOrchestrator (val)
    -- upvalues: FreeTrialTopBarChip (val), FFlagFreeTrialChipBuyAnimation (val), u74 (ref), chipImage (val), u72 (ref)
    -- upvalues: report (val), getInExperienceShopStore (val), u78 (ref), submitNotification (val), u76 (ref)
    -- upvalues: FIntFreeTrialUpsellAutoDismissAfterSecs (val)
    -- types: a1: string, a2: table
    local v1 = u75

    if v1 ~= nil then
        task.cancel(v1)

        u75 = nil
    end

    u77 = u77 + 1
    local u9 = u77
    u75 = task.delay(
        FIntFreeTrialUpsellTimerSecs,
        function()
            -- Line: 302
            -- upvalues: u75 (upval), u9 (val), u77 (upval), u49 (upval), a1 (val), NotificationsOrchestrator (upval)
            -- upvalues: FreeTrialTopBarChip (upval), FFlagFreeTrialChipBuyAnimation (upval), u74 (upval)
            -- upvalues: chipImage (upval), u72 (upval), report (upval), getInExperienceShopStore (upval), u78 (upval)
            -- upvalues: a2 (val), submitNotification (upval), u76 (upval)
            -- upvalues: FIntFreeTrialUpsellAutoDismissAfterSecs (upval)
            local v1, v2
            u75 = nil

            if u9 ~= u77 then
                return
            end

            local v3 = u49(false)

            if v3 ~= a1 then
                v1 = u49(false)

                if v1 ~= nil then
                    v2 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                    v3 = false

                    if v2 ~= nil then
                        v3 = false

                        if v2.payload.slot == "FreeTrialTopBarChip" then
                            v3 = v2.handle == v1
                        end
                    end
                else
                    v3 = false
                end

                if v3 then
                    return
                end
            end

            v3 = u49(false)

            if v3 == a1 then
                v1 = u49(false)

                if v1 ~= nil then
                    v2 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                    v3 = false

                    if v2 ~= nil then
                        v3 = false

                        if v2.payload.slot == "FreeTrialTopBarChip" then
                            v3 = v2.handle == v1
                        end
                    end
                else
                    v3 = false
                end

                if v3 then
                    if FFlagFreeTrialChipBuyAnimation then
                        u74(chipImage(false))
                        u72(true)
                    end

                    report({type = "dismissed", reason = "timeout"})
                end
            end

            v3 = getInExperienceShopStore(false)
            u78 = u9

            ;(v3.currentlyOwnsGamePass(a2.gamePassId):andThen(function(a1)
                -- Line: 318
                -- upvalues: u9 (upval), u77 (upval), u78 (upval), FFlagFreeTrialChipBuyAnimation (upval), u72 (upval)
                -- upvalues: a2 (upval), submitNotification (upval), u76 (upval)
                -- upvalues: FIntFreeTrialUpsellAutoDismissAfterSecs (upval), u49 (upval)
                -- upvalues: NotificationsOrchestrator (upval), FreeTrialTopBarChip (upval), report (upval)
                -- types: a1: boolean
                if u9 ~= u77 then
                    return
                end

                u78 = nil

                if a1 then
                    if FFlagFreeTrialChipBuyAnimation then
                        u72(false)
                    end

                    return
                end

                local u12 = submitNotification("upsell", a2)

                if u12 ~= nil then
                    local v1 = u76

                    if v1 ~= nil then
                        task.cancel(v1)

                        u76 = nil
                    end

                    v1 = FIntFreeTrialUpsellAutoDismissAfterSecs

                    if not (v1 <= 0) then
                        u76 = task.delay(
                            v1,
                            function()
                                -- Line: 214
                                -- upvalues: u76 (upval), u49 (upval), u12 (val), NotificationsOrchestrator (upval)
                                -- upvalues: FreeTrialTopBarChip (upval), report (upval)
                                u76 = nil
                                local v1 = u49(false)

                                if v1 == u12 then
                                    local v2 = u49(false)

                                    if v2 ~= nil then
                                        local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                                        v1 = false

                                        if v3 ~= nil then
                                            v1 = false

                                            if v3.payload.slot == "FreeTrialTopBarChip" then
                                                v1 = v3.handle == v2
                                            end
                                        end
                                    else
                                        v1 = false
                                    end

                                    if v1 then
                                        report({type = "dismissed", reason = "timeout"})
                                    end
                                end
                            end
                        )
                    end
                end

                if FFlagFreeTrialChipBuyAnimation then
                    u72(false)
                end
            end)):catch(function()
                -- Line: 336
                -- upvalues: u9 (upval), u77 (upval), u78 (upval), a2 (upval), submitNotification (upval), u76 (upval)
                -- upvalues: FIntFreeTrialUpsellAutoDismissAfterSecs (upval), u49 (upval)
                -- upvalues: NotificationsOrchestrator (upval), FreeTrialTopBarChip (upval), report (upval)
                -- upvalues: FFlagFreeTrialChipBuyAnimation (upval), u72 (upval)
                if u9 ~= u77 then
                    return
                end

                u78 = nil
                local u7 = submitNotification("upsell", a2)

                if u7 ~= nil then
                    local v1 = u76

                    if v1 ~= nil then
                        task.cancel(v1)

                        u76 = nil
                    end

                    v1 = FIntFreeTrialUpsellAutoDismissAfterSecs

                    if not (v1 <= 0) then
                        u76 = task.delay(
                            v1,
                            function()
                                -- Line: 214
                                -- upvalues: u76 (upval), u49 (upval), u7 (val), NotificationsOrchestrator (upval)
                                -- upvalues: FreeTrialTopBarChip (upval), report (upval)
                                u76 = nil
                                local v1 = u49(false)

                                if v1 == u7 then
                                    local v2 = u49(false)

                                    if v2 ~= nil then
                                        local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                                        v1 = false

                                        if v3 ~= nil then
                                            v1 = false

                                            if v3.payload.slot == "FreeTrialTopBarChip" then
                                                v1 = v3.handle == v2
                                            end
                                        end
                                    else
                                        v1 = false
                                    end

                                    if v1 then
                                        report({type = "dismissed", reason = "timeout"})
                                    end
                                end
                            end
                        )
                    end
                end

                if FFlagFreeTrialChipBuyAnimation then
                    u72(false)
                end
            end)
        end
    )
end

local function start()
    -- Line: 344
    -- upvalues: u44 (ref), getInExperienceShopStore (val), Signals (val), u49 (val), NotificationsOrchestrator (val)
    -- upvalues: FreeTrialTopBarChip (val), submitNotification (val), FIntFreeTrialUpsellTimerSecs (val), u75 (ref)
    -- upvalues: u77 (ref), FFlagFreeTrialChipBuyAnimation (val), u74 (ref), chipImage (val), u72 (ref), report (val)
    -- upvalues: u78 (ref), u76 (ref), FIntFreeTrialUpsellAutoDismissAfterSecs (val)
    -- upvalues: dismissActiveForPurchasedGamePass (val), u43 (ref)
    if u44 then
        return
    end

    u44 = true
    local u2 = nil
    local u5 = getInExperienceShopStore(false)
    local u9 = Signals.createEffect(function(a1)
        -- Line: 352
        -- upvalues: u5 (val), u2 (ref), u49 (upval), NotificationsOrchestrator (upval), FreeTrialTopBarChip (upval)
        -- upvalues: submitNotification (upval), FIntFreeTrialUpsellTimerSecs (upval), u75 (upval), u77 (upval)
        -- upvalues: FFlagFreeTrialChipBuyAnimation (upval), u74 (upval), chipImage (upval), u72 (upval), report (upval)
        -- upvalues: getInExperienceShopStore (upval), u78 (upval), u76 (upval)
        -- upvalues: FIntFreeTrialUpsellAutoDismissAfterSecs (upval)
        local v1 = u5.getTrialRedeemThumbnail(a1)

        if v1 ~= nil and v1 ~= u2 then
            local v2, v3
            u2 = v1
            local v4 = u49(false)

            if v4 ~= nil then
                v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                v2 = false

                if v3 ~= nil then
                    v2 = false

                    if v3.payload.slot == "FreeTrialTopBarChip" then
                        v2 = v3.handle == v4
                    end
                end
            else
                v2 = false
            end

            if v2 then
                return
            end

            local u24 = {image = v1.image, gamePassId = v1.gamePassId}
            local u31 = submitNotification("active", u24)

            if u31 ~= nil and FIntFreeTrialUpsellTimerSecs > 0 then
                v3 = u75

                if v3 ~= nil then
                    task.cancel(v3)

                    u75 = nil
                end

                u77 = u77 + 1
                local u41 = u77
                u75 = task.delay(
                    FIntFreeTrialUpsellTimerSecs,
                    function()
                        -- Line: 302
                        -- upvalues: u75 (upval), u41 (val), u77 (upval), u49 (upval), u31 (val)
                        -- upvalues: NotificationsOrchestrator (upval), FreeTrialTopBarChip (upval)
                        -- upvalues: FFlagFreeTrialChipBuyAnimation (upval), u74 (upval), chipImage (upval), u72 (upval)
                        -- upvalues: report (upval), getInExperienceShopStore (upval), u78 (upval), u24 (val)
                        -- upvalues: submitNotification (upval), u76 (upval)
                        -- upvalues: FIntFreeTrialUpsellAutoDismissAfterSecs (upval)
                        local v1, v2
                        u75 = nil

                        if u41 ~= u77 then
                            return
                        end

                        local v3 = u49(false)

                        if v3 ~= u31 then
                            v1 = u49(false)

                            if v1 ~= nil then
                                v2 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                                v3 = false

                                if v2 ~= nil then
                                    v3 = false

                                    if v2.payload.slot == "FreeTrialTopBarChip" then
                                        v3 = v2.handle == v1
                                    end
                                end
                            else
                                v3 = false
                            end

                            if v3 then
                                return
                            end
                        end

                        v3 = u49(false)

                        if v3 == u31 then
                            v1 = u49(false)

                            if v1 ~= nil then
                                v2 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                                v3 = false

                                if v2 ~= nil then
                                    v3 = false

                                    if v2.payload.slot == "FreeTrialTopBarChip" then
                                        v3 = v2.handle == v1
                                    end
                                end
                            else
                                v3 = false
                            end

                            if v3 then
                                if FFlagFreeTrialChipBuyAnimation then
                                    u74(chipImage(false))
                                    u72(true)
                                end

                                report({type = "dismissed", reason = "timeout"})
                            end
                        end

                        v3 = getInExperienceShopStore(false)
                        u78 = u41

                        ;(v3.currentlyOwnsGamePass(u24.gamePassId):andThen(function(a1)
                            -- Line: 318
                            -- upvalues: u41 (upval), u77 (upval), u78 (upval), FFlagFreeTrialChipBuyAnimation (upval)
                            -- upvalues: u72 (upval), u24 (upval), submitNotification (upval), u76 (upval)
                            -- upvalues: FIntFreeTrialUpsellAutoDismissAfterSecs (upval), u49 (upval)
                            -- upvalues: NotificationsOrchestrator (upval), FreeTrialTopBarChip (upval), report (upval)
                            -- types: a1: boolean
                            if u41 ~= u77 then
                                return
                            end

                            u78 = nil

                            if a1 then
                                if FFlagFreeTrialChipBuyAnimation then
                                    u72(false)
                                end

                                return
                            end

                            local u12 = submitNotification("upsell", u24)

                            if u12 ~= nil then
                                local v1 = u76

                                if v1 ~= nil then
                                    task.cancel(v1)

                                    u76 = nil
                                end

                                v1 = FIntFreeTrialUpsellAutoDismissAfterSecs

                                if not (v1 <= 0) then
                                    u76 = task.delay(
                                        v1,
                                        function()
                                            -- Line: 214
                                            -- upvalues: u76 (upval), u49 (upval), u12 (val)
                                            -- upvalues: NotificationsOrchestrator (upval), FreeTrialTopBarChip (upval)
                                            -- upvalues: report (upval)
                                            u76 = nil
                                            local v1 = u49(false)

                                            if v1 == u12 then
                                                local v2 = u49(false)

                                                if v2 ~= nil then
                                                    local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                                                    v1 = false

                                                    if v3 ~= nil then
                                                        v1 = false

                                                        if v3.payload.slot == "FreeTrialTopBarChip" then
                                                            v1 = v3.handle == v2
                                                        end
                                                    end
                                                else
                                                    v1 = false
                                                end

                                                if v1 then
                                                    report({type = "dismissed", reason = "timeout"})
                                                end
                                            end
                                        end
                                    )
                                end
                            end

                            if FFlagFreeTrialChipBuyAnimation then
                                u72(false)
                            end
                        end)):catch(function()
                            -- Line: 336
                            -- upvalues: u41 (upval), u77 (upval), u78 (upval), u24 (upval), submitNotification (upval)
                            -- upvalues: u76 (upval), FIntFreeTrialUpsellAutoDismissAfterSecs (upval), u49 (upval)
                            -- upvalues: NotificationsOrchestrator (upval), FreeTrialTopBarChip (upval), report (upval)
                            -- upvalues: FFlagFreeTrialChipBuyAnimation (upval), u72 (upval)
                            if u41 ~= u77 then
                                return
                            end

                            u78 = nil
                            local u7 = submitNotification("upsell", u24)

                            if u7 ~= nil then
                                local v1 = u76

                                if v1 ~= nil then
                                    task.cancel(v1)

                                    u76 = nil
                                end

                                v1 = FIntFreeTrialUpsellAutoDismissAfterSecs

                                if not (v1 <= 0) then
                                    u76 = task.delay(
                                        v1,
                                        function()
                                            -- Line: 214
                                            -- upvalues: u76 (upval), u49 (upval), u7 (val)
                                            -- upvalues: NotificationsOrchestrator (upval), FreeTrialTopBarChip (upval)
                                            -- upvalues: report (upval)
                                            u76 = nil
                                            local v1 = u49(false)

                                            if v1 == u7 then
                                                local v2 = u49(false)

                                                if v2 ~= nil then
                                                    local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(false)
                                                    v1 = false

                                                    if v3 ~= nil then
                                                        v1 = false

                                                        if v3.payload.slot == "FreeTrialTopBarChip" then
                                                            v1 = v3.handle == v2
                                                        end
                                                    end
                                                else
                                                    v1 = false
                                                end

                                                if v1 then
                                                    report({type = "dismissed", reason = "timeout"})
                                                end
                                            end
                                        end
                                    )
                                end
                            end

                            if FFlagFreeTrialChipBuyAnimation then
                                u72(false)
                            end
                        end)
                    end
                )
            end
        end
    end)
    local u13 = Signals.createEffect(function(a1)
        -- Line: 371
        -- upvalues: u5 (val), dismissActiveForPurchasedGamePass (upval)
        local v1 = u5.getPurchasedOwnedGamePass(a1)

        if v1 == nil then
            return
        end

        dismissActiveForPurchasedGamePass(v1.gamePassId, true)
    end)

    function u43() -- Line: 378; upvalues: u9 (val), u13 (val)
        u9()
        u13()
    end
end

return (setmetatable(
    {
        isShowing = isChipShowing,
        isPresented = function(a1)
            -- Line: 94
            -- upvalues: u49 (val), NotificationsOrchestrator (val), FreeTrialTopBarChip (val), u71 (ref)
            local v1
            local v2 = u49(a1)

            if v2 ~= nil then
                local v3 = NotificationsOrchestrator.getActiveForSlot(FreeTrialTopBarChip)(a1)
                v1 = false

                if v3 ~= nil then
                    v1 = false

                    if v3.payload.slot == "FreeTrialTopBarChip" then
                        v1 = v3.handle == v2
                    end
                end
            else
                v1 = false
            end

            if v1 then
                return true
            end

            return u71(a1 or false)
        end,
        handle = u49,
        image = chipImage,
        textKey = function(a1) -- Line: 116; upvalues: active (val)
            if active(a1) == "upsell" then
                return "Feature.Catalog.Action.Buy"
            end

            return "Feature.InExperienceShop.Label.Active"
        end,
        isEmphasis = function(a1) -- Line: 123; upvalues: active (val)
            return active(a1) == "upsell"
        end,
        promptsPurchase = function(a1) -- Line: 127; upvalues: active (val)
            return active(a1) == "upsell"
        end,
        promptPurchase = function()
            -- Line: 273
            -- upvalues: report (val), u79 (ref), InExperienceShop (val), FFlagEnableNotificationsBuyModalSurface (val)
            -- upvalues: Parent (val)
            report({type = "activated"})

            local v1 = u79
            report({type = "dismissed", reason = "activated"})

            if v1 ~= nil and v1 ~= "" then
                require(InExperienceShop.initiateShopItemPurchase)(v1, "GamePass", nil, nil, if not FFlagEnableNotificationsBuyModalSurface then nil else require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface.TopBarChip)
            end
        end,
        dismissActiveForPurchasedGamePass = dismissActiveForPurchasedGamePass,
        reportMounted = function() -- Line: 155; upvalues: report (val)
            report({type = "mounted"})
        end,
        reportViewed = function() -- Line: 159; upvalues: report (val)
            report({type = "viewed"})
        end,
        reportActivated = function() -- Line: 163; upvalues: report (val)
            report({type = "activated"})
        end,
        dismiss = function() -- Line: 168; upvalues: FFlagFreeTrialChipBuyAnimation (val), u72 (ref), report (val)
            if FFlagFreeTrialChipBuyAnimation then
                u72(false)
            end

            report({type = "dismissed", reason = "user"})
        end,
    },
    {
        __call = function(a1) -- Line: 415; upvalues: start (val), isChipShowing (val)
            start()
            return isChipShowing
        end,
    }
))