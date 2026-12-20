-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator.Internal.createNotificationsStore
-- Decompile time: 31.83 ms

local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
local Parent = NotificationsOrchestrator.Parent

require(Parent.Signals)

local createSessionScopedSignal = (require(Parent.SignalsUtils)).createSessionScopedSignal
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local OrchestratorDebugLogger = require(NotificationsOrchestrator.Internal.OrchestratorDebugLogger)
local ExposureTracker = require(NotificationsOrchestrator.Internal.ExposureTracker)
local FFlagEnableNotificationsOrchestratorUnifiedLogging = require(NotificationsOrchestrator.Flags.FFlagEnableNotificationsOrchestratorUnifiedLogging)
local evaluate = require(NotificationsOrchestrator.Internal.evaluate)
local SlotGroupBySlotId = require(NotificationsOrchestrator.Config.SlotGroupBySlotId)
local SlotConfigBySlotId_2 = require(NotificationsOrchestrator.Config.SlotConfigBySlotId)
local getSlotConfig = SlotConfigBySlotId_2.getSlotConfig
local SlotConfigBySlotId = SlotConfigBySlotId_2.SlotConfigBySlotId
local getSlotGroupConfig = require(NotificationsOrchestrator.Config.SlotGroupConfigByGroupId).getSlotGroupConfig

require(NotificationsOrchestrator.Types)

local RunService = game:GetService("RunService")

local function sendReportLog(a1) -- Line: 80; upvalues: NotificationsOrchestrator (val); types: a1: table
    pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), a1 (val)
        require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(a1)
    end)
end

local function reportLogFromEntry(a1, a2, a3, a4) -- Line: 87; types: a1: table, a2: string, a3: string?, a4: string?
    return {
        slot = a1.slotId,
        eventType = a2,
        reason = a3,
        actionId = a4,
        handle = a1.handle,
        lifecycleKey = a1.lifecycleKey,
        source = a1.source,
        itemId = a1.itemId,
        itemType = a1.itemType,
    }
end

return function()
    -- Line: 110
    -- upvalues: LocalUserIdStore (val), createSessionScopedSignal (val), SlotGroupBySlotId (val)
    -- upvalues: SlotConfigBySlotId (val), getSlotGroupConfig (val), getSlotConfig (val), evaluate (val)
    -- upvalues: ExposureTracker (val), FFlagEnableNotificationsOrchestratorUnifiedLogging (val)
    -- upvalues: NotificationsOrchestrator (val), OrchestratorDebugLogger (val), RunService (val)
    local u0 = {}
    local u1 = {}
    local u2 = {}
    local u3 = 0
    local u4 = 0
    local u8 = LocalUserIdStore.getCurrentUserId(false)
    local u9 = false

    local function resetQueuesIfSessionChanged()
        -- Line: 125
        -- upvalues: LocalUserIdStore (upval), u8 (ref), u1 (val), u2 (val)
        local v1 = LocalUserIdStore.getCurrentUserId(false)

        if v1 == u8 then
            return
        end

        u8 = v1
        table.clear(u1)
        table.clear(u2)
    end

    local function slotSignals(a1) -- Line: 135; upvalues: u0 (val), createSessionScopedSignal (upval)
        local v1 = u0[a1]

        if v1 ~= nil then
            return v1
        end

        local v2, v3 = createSessionScopedSignal(nil)
        local v4 = {getActive = v2, setActive = v3}
        u0[a1] = v4

        return v4
    end

    local function slotGroup(a1) -- Line: 153; upvalues: SlotGroupBySlotId (upval)
        return SlotGroupBySlotId[a1]
    end

    local function queueKeyForSlot(a1) -- Line: 158; upvalues: SlotGroupBySlotId (upval)
        local v1 = SlotGroupBySlotId[a1]

        if v1 ~= nil then
            return (("group:%*"):format(v1))
        end

        return (("slot:%*"):format(a1))
    end

    local function getQueue(a1) -- Line: 167; upvalues: u2 (val); types: a1: string
        local v1 = u2[a1]

        if v1 ~= nil then
            return v1
        end

        local v2 = {waiting = {}}
        u2[a1] = v2

        return v2
    end

    local function publish(a1) -- Line: 180; upvalues: u0 (val), createSessionScopedSignal (upval); types: a1: table
        local v1, v2, v3, v4, v5
        local payload = a1.payload

        if payload == nil then
            local slotId = a1.slotId
            v2 = u0[slotId]

            if v2 == nil then
                v3, v4 = createSessionScopedSignal(nil)
                v5 = {getActive = v3, setActive = v4}
                u0[slotId] = v5
                v1 = v5
            else
                v1 = v2
            end

            v1.setActive(nil)

            return
        end

        local slotId_2 = a1.slotId
        v2 = u0[slotId_2]

        if v2 == nil then
            v3, v4 = createSessionScopedSignal(nil)
            v5 = {getActive = v3, setActive = v4}
            u0[slotId_2] = v5
            v1 = v5
        else
            v1 = v2
        end

        v1.setActive({handle = a1.handle, payload = payload})
    end

    local function removeFromWaiting(a1, a2) -- Line: 192; types: a1: table, a2: table
        for i, j in a1 do
            if j == a2 then
                table.remove(a1, i)
                return
            end
        end
    end

    local function requestFrequency(a1) -- Line: 201
        local lifecyclePolicy = a1.lifecyclePolicy

        if lifecyclePolicy ~= nil then
            return lifecyclePolicy.frequency
        end

        return nil
    end

    local function resolveFrequency(a1)
        -- Line: 209
        -- upvalues: SlotConfigBySlotId (upval), SlotGroupBySlotId (upval), getSlotGroupConfig (upval)
        -- upvalues: getSlotConfig (upval)
        local lifecyclePolicy = a1.lifecyclePolicy
        local frequency = if lifecyclePolicy == nil then nil else lifecyclePolicy.frequency

        if frequency ~= nil then
            return frequency
        end

        local v1 = SlotConfigBySlotId[a1.slotId]

        if v1 ~= nil then
            local lifecycle = v1.lifecycle
            local frequency_2 = if lifecycle == nil then nil else lifecycle.frequency

            if frequency_2 ~= nil then
                return frequency_2
            end
        end

        local slotId = a1.slotId
        local v2 = SlotGroupBySlotId[slotId]

        if v2 ~= nil then
            return getSlotGroupConfig(v2).frequency
        end

        if v1 ~= nil then
            return nil
        end

        local lifecycle_2 = getSlotConfig(a1.slotId).lifecycle

        if lifecycle_2 ~= nil then
            return lifecycle_2.frequency
        end

        return nil
    end

    local function resolveWindow(a1) -- Line: 239
        local window = if a1 == nil then nil else a1.window

        if window ~= nil then
            return window
        end

        return "forever"
    end

    local function isEligible(a1, a2, a3) -- Line: 247; upvalues: evaluate (upval), ExposureTracker (upval)
        return evaluate(
            a2,
            a3,
            function() -- Line: 248; upvalues: ExposureTracker (upval), a1 (val), a3 (val)
                return ExposureTracker.getExposure(a1, a3)
            end,
            ExposureTracker.now()
        )
    end

    local function describeWindow(a1) -- Line: 253
        if typeof(a1) == "table" then
            return (("rolling:%*s"):format(a1.seconds))
        end

        return a1
    end

    local function takeHighestPriority(a1)
        -- Line: 260
        -- upvalues: u9 (ref), u1 (val), FFlagEnableNotificationsOrchestratorUnifiedLogging (upval)
        -- upvalues: NotificationsOrchestrator (upval), evaluate (upval), ExposureTracker (upval)
        -- upvalues: OrchestratorDebugLogger (upval), removeFromWaiting (val)
        -- types: a1: table
        local frequency, v1, v2
        local v3 = nil

        for i = #a1, 1, -1 do
            local u9_2 = a1[i]

            if not u9 or not u9_2.suppressWhileInExperienceShopOpen then
                local lifecycleKey = u9_2.lifecycleKey
                frequency = u9_2.frequency
                local window = u9_2.window

                if evaluate(
                    frequency,
                    window,
                    function() -- Line: 248; upvalues: ExposureTracker (upval), lifecycleKey (val), window (val)
                        return ExposureTracker.getExposure(lifecycleKey, window)
                    end,
                    ExposureTracker.now()
                ) then
                    v1 = v3
                    v2 = true

                    if v1 ~= nil then
                        v2 = true

                        if not (v1.priority < u9_2.priority) then
                            v2 = false

                            if u9_2.priority == v1.priority then
                                v2 = u9_2.submissionOrder < v1.submissionOrder
                            end
                        end
                    end

                    if v2 then
                        v3 = u9_2
                    end
                else
                    OrchestratorDebugLogger.logLazy(function()
                        -- Line: 273
                        -- upvalues: u9_2 (val), ExposureTracker (upval)
                        local frequency = u9_2.frequency
                        local maxImpressions = if frequency == nil then nil else frequency.maxImpressions
                        local cooldownSeconds = if frequency == nil then nil else frequency.cooldownSeconds
                        local v1 = ExposureTracker.getCount(u9_2.lifecycleKey, u9_2.window)
                        local handle = u9_2.handle
                        local slotId = u9_2.slotId
                        local lifecycleKey = u9_2.lifecycleKey
                        local window = u9_2.window

                        return (("drop ineligible: handle=%* slotId=%* lifecycleKey=%* count=%* maxImpressions=%* cooldownSeconds=%* window=%*"):format(handle, slotId, lifecycleKey, v1, maxImpressions, cooldownSeconds, if typeof(window) ~= "table" then window else ("rolling:%*s"):format(window.seconds)))
                    end)

                    u1[u9_2.handle] = nil
                    table.remove(a1, i)

                    if FFlagEnableNotificationsOrchestratorUnifiedLogging then
                        local u57 = {
                            eventType = "promoteDropped",
                            reason = "frequency",
                            slot = u9_2.slotId,
                            handle = u9_2.handle,
                            lifecycleKey = u9_2.lifecycleKey,
                            source = u9_2.source,
                            itemId = u9_2.itemId,
                            itemType = u9_2.itemType,
                        }
                        pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u57 (val)
                            require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u57)
                        end)
                    end
                end
            else
                u1[u9_2.handle] = nil
                table.remove(a1, i)

                if FFlagEnableNotificationsOrchestratorUnifiedLogging then
                    local u20 = {
                        eventType = "suppressed",
                        slot = u9_2.slotId,
                        handle = u9_2.handle,
                        lifecycleKey = u9_2.lifecycleKey,
                        source = u9_2.source,
                        itemId = u9_2.itemId,
                        itemType = u9_2.itemType,
                    }
                    pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u20 (val)
                        require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u20)
                    end)
                end
            end
        end

        if v3 == nil then
            return nil
        end

        removeFromWaiting(a1, v3)

        return v3
    end

    local function removeEntry(a1)
        -- Line: 304
        -- upvalues: u1 (val), u2 (val), OrchestratorDebugLogger (upval), removeFromWaiting (val), u0 (val)
        -- upvalues: createSessionScopedSignal (upval), takeHighestPriority (val), publish (val)
        -- types: a1: table
        local v1
        u1[a1.handle] = nil
        local v2 = u2[a1.queueKey]

        if v2 == nil then
            OrchestratorDebugLogger.logLazy(function() -- Line: 308; upvalues: a1 (val)
                return (("remove: handle=%* slotId=%* lifecycleKey=%* queue=missing"):format(a1.handle, a1.slotId, a1.lifecycleKey))
            end)
            return
        end

        if v2.active ~= a1 then
            removeFromWaiting(v2.waiting, a1)

            OrchestratorDebugLogger.logLazy(function() -- Line: 316; upvalues: a1 (val)
                return (("remove waiting: handle=%* slotId=%* lifecycleKey=%*"):format(a1.handle, a1.slotId, a1.lifecycleKey))
            end)

            return
        end

        v2.active = nil
        local slotId = a1.slotId
        local v3 = u0[slotId]

        if v3 == nil then
            local v4, v5 = createSessionScopedSignal(nil)
            local v6 = {getActive = v4, setActive = v5}
            u0[slotId] = v6
            v1 = v6
        else
            v1 = v3
        end

        v1.setActive(nil)

        local u39 = takeHighestPriority(v2.waiting)

        if u39 == nil then
            OrchestratorDebugLogger.logLazy(function() -- Line: 334; upvalues: a1 (val)
                return (("remove active: handle=%* slotId=%* lifecycleKey=%* slot=empty"):format(a1.handle, a1.slotId, a1.lifecycleKey))
            end)
            return
        end

        OrchestratorDebugLogger.logLazy(function() -- Line: 326; upvalues: a1 (val), u39 (val)
            return (("remove active: handle=%* slotId=%* lifecycleKey=%* promote=%*"):format(a1.handle, a1.slotId, a1.lifecycleKey, u39.handle))
        end)

        v2.active = u39
        publish(u39)
    end

    return {
        submit = function(a1)
            -- Line: 339
            -- upvalues: LocalUserIdStore (upval), u8 (ref), u1 (val), u2 (val), RunService (upval)
            -- upvalues: OrchestratorDebugLogger (upval), u9 (ref)
            -- upvalues: FFlagEnableNotificationsOrchestratorUnifiedLogging (upval), NotificationsOrchestrator (upval)
            -- upvalues: resolveFrequency (val), evaluate (upval), ExposureTracker (upval), u3 (ref), u4 (ref)
            -- upvalues: SlotGroupBySlotId (upval), publish (val)
            local v1
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 ~= u8 then
                u8 = v2
                table.clear(u1)
                table.clear(u2)
            end

            if not (if a1.enableOnStudio == nil then false else a1.enableOnStudio)
                and RunService:IsStudio() then
                OrchestratorDebugLogger.logLazy(function() -- Line: 343; upvalues: a1 (val)
                    return (("submit discarded: slotId=%* lifecycleKey=%* reason=studio"):format(a1.slotId, a1.lifecycleKey))
                end)
                return nil
            end

            if u9 and a1.suppressWhileInExperienceShopOpen then
                OrchestratorDebugLogger.logLazy(function() -- Line: 352; upvalues: a1 (val)
                    return (("submit discarded: slotId=%* lifecycleKey=%* reason=shopOpen"):format(a1.slotId, a1.lifecycleKey))
                end)

                if FFlagEnableNotificationsOrchestratorUnifiedLogging then
                    local u35 = {
                        eventType = "suppressed",
                        slot = a1.slotId,
                        lifecycleKey = a1.lifecycleKey,
                        source = a1.source,
                        itemId = a1.itemId,
                        itemType = a1.itemType,
                    }
                    pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u35 (val)
                        require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u35)
                    end)
                end

                return nil
            end

            OrchestratorDebugLogger.logLazy(function() -- Line: 368; upvalues: a1 (val)
                return (("submit: slotId=%* lifecycleKey=%*"):format(a1.slotId, a1.lifecycleKey))
            end)

            local u52 = resolveFrequency(a1)
            local window = if u52 == nil then nil else u52.window
            local u57 = if window == nil then "forever" else window
            local lifecycleKey = a1.lifecycleKey

            if not evaluate(
                u52,
                u57,
                function() -- Line: 248; upvalues: ExposureTracker (upval), lifecycleKey (val), u57 (val)
                    return ExposureTracker.getExposure(lifecycleKey, u57)
                end,
                ExposureTracker.now()
            ) then
                OrchestratorDebugLogger.logLazy(function()
                    -- Line: 375
                    -- upvalues: u52 (val), ExposureTracker (upval), a1 (val), u57 (val)
                    local maxImpressions = if u52 == nil then nil else u52.maxImpressions
                    local cooldownSeconds = if u52 == nil then nil else u52.cooldownSeconds
                    local v1 = ExposureTracker.getCount(a1.lifecycleKey, u57)
                    local slotId = a1.slotId
                    local lifecycleKey = a1.lifecycleKey

                    return (("submit discarded: slotId=%* lifecycleKey=%* count=%* maxImpressions=%* cooldownSeconds=%* window=%*"):format(slotId, lifecycleKey, v1, maxImpressions, cooldownSeconds, if typeof(u57) ~= "table" then u57 else ("rolling:%*s"):format(u57.seconds)))
                end)

                if FFlagEnableNotificationsOrchestratorUnifiedLogging then
                    local u78 = {
                        eventType = "submitDropped",
                        reason = "frequency",
                        slot = a1.slotId,
                        lifecycleKey = a1.lifecycleKey,
                        source = a1.source,
                        itemId = a1.itemId,
                        itemType = a1.itemType,
                    }
                    pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u78 (val)
                        require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u78)
                    end)
                end

                return nil
            end

            u3 = u3 + 1
            u4 = u4 + 1
            local u94 = tostring(u3)
            local u95 = {
                handle = u94,
                slotId = a1.slotId,
                lifecycleKey = a1.lifecycleKey,
                window = u57,
                frequency = u52,
            }
            u95.priority = if a1.priority == nil then 0 else a1.priority
            u95.payload = a1.slotDisplayPayload
            u95.source = if not FFlagEnableNotificationsOrchestratorUnifiedLogging then nil else a1.source
            u95.itemId = if not FFlagEnableNotificationsOrchestratorUnifiedLogging then nil else a1.itemId
            u95.itemType = if not FFlagEnableNotificationsOrchestratorUnifiedLogging then
                nil
            else
                a1.itemType
            u95.submissionOrder = u4
            local slotId = a1.slotId
            local v3 = SlotGroupBySlotId[slotId]
            u95.queueKey = if v3 == nil then ("slot:%*"):format(slotId) else ("group:%*"):format(v3)
            u95.suppressWhileInExperienceShopOpen = a1.suppressWhileInExperienceShopOpen
            u1[u94] = u95
            local queueKey = u95.queueKey
            v3 = u2[queueKey]

            if v3 == nil then
                local v4 = {waiting = {}}
                u2[queueKey] = v4
                v1 = v4
            else
                v1 = v3
            end

            if v1.active == nil then
                OrchestratorDebugLogger.logLazy(function() -- Line: 433; upvalues: u94 (val), u95 (val)
                    return (("submit shown: handle=%* slotId=%* lifecycleKey=%*"):format(u94, u95.slotId, u95.lifecycleKey))
                end)

                v1.active = u95
                publish(u95)

                return u94
            end

            local handle = v1.active.handle
            OrchestratorDebugLogger.logLazy(function() -- Line: 423; upvalues: u94 (val), u95 (val), handle (val)
                return (("submit queued: handle=%* slotId=%* lifecycleKey=%* behind=%*"):format(u94, u95.slotId, u95.lifecycleKey, handle))
            end)

            table.insert(v1.waiting, u95)

            if FFlagEnableNotificationsOrchestratorUnifiedLogging then
                local u172 = {
                    eventType = "queued",
                    slot = u95.slotId,
                    handle = u95.handle,
                    lifecycleKey = u95.lifecycleKey,
                    source = u95.source,
                    itemId = u95.itemId,
                    itemType = u95.itemType,
                }
                pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u172 (val)
                    require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u172)
                end)
            end

            return u94
        end,
        revoke = function(a1)
            -- Line: 470
            -- upvalues: LocalUserIdStore (upval), u8 (ref), u1 (val), u2 (val), OrchestratorDebugLogger (upval)
            -- upvalues: removeEntry (val), FFlagEnableNotificationsOrchestratorUnifiedLogging (upval)
            -- upvalues: NotificationsOrchestrator (upval)
            local v1 = LocalUserIdStore.getCurrentUserId(false)

            if v1 ~= u8 then
                u8 = v1
                table.clear(u1)
                table.clear(u2)
            end

            OrchestratorDebugLogger.logLazy(function() -- Line: 472; upvalues: a1 (val)
                return (("revoke: handle=%*"):format(a1))
            end)

            v1 = u1[a1]

            if v1 == nil then
                OrchestratorDebugLogger.logLazy(function() -- Line: 477; upvalues: a1 (val)
                    return (("revoke ignored: handle=%*"):format(a1))
                end)
                return
            end

            removeEntry(v1)

            if FFlagEnableNotificationsOrchestratorUnifiedLogging then
                local u27 = {
                    eventType = "revoked",
                    slot = v1.slotId,
                    handle = v1.handle,
                    lifecycleKey = v1.lifecycleKey,
                    source = v1.source,
                    itemId = v1.itemId,
                    itemType = v1.itemType,
                }
                pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u27 (val)
                    require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u27)
                end)
            end
        end,
        report = function(a1, a2, a3)
            -- Line: 488
            -- upvalues: LocalUserIdStore (upval), u8 (ref), u1 (val), u2 (val), OrchestratorDebugLogger (upval)
            -- upvalues: FFlagEnableNotificationsOrchestratorUnifiedLogging (upval), NotificationsOrchestrator (upval)
            -- upvalues: ExposureTracker (upval), evaluate (upval), removeEntry (val)
            local v1 = LocalUserIdStore.getCurrentUserId(false)

            if v1 ~= u8 then
                u8 = v1
                table.clear(u1)
                table.clear(u2)
            end

            OrchestratorDebugLogger.logLazy(function() -- Line: 490; upvalues: a1 (val), a2 (val), a3 (val)
                return (("report: slot=%* key=%* event=%*"):format(a1, a2, a3.type))
            end)

            if a3.type == "suppressed" then
                if FFlagEnableNotificationsOrchestratorUnifiedLogging then
                    local u23 = {eventType = "suppressed", slot = a1, lifecycleKey = a2}
                    pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u23 (val)
                        require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u23)
                    end)
                end

                return
            end

            local u28 = u1[a2]

            if u28 ~= nil and u28.slotId == a1 then
                local v2 = false

                if a3.type == "viewed" then
                    ExposureTracker.record(u28.lifecycleKey, u28.window)

                    local frequency = u28.frequency
                    local maxImpressions = if frequency == nil then nil else frequency.maxImpressions
                    local v3 = if maxImpressions == nil then nil else maxImpressions + 1

                    if v3 ~= nil then
                        local lifecycleKey = u28.lifecycleKey
                        local window = u28.window

                        if not evaluate(
                            {maxImpressions = v3},
                            window,
                            function()
                                -- Line: 248
                                -- upvalues: ExposureTracker (upval), lifecycleKey (val), window (val)
                                return ExposureTracker.getExposure(lifecycleKey, window)
                            end,
                            ExposureTracker.now()
                        ) then
                            OrchestratorDebugLogger.logLazy(function()
                                -- Line: 528
                                -- upvalues: ExposureTracker (upval), u28 (val), maxImpressions (val)
                                local v1 = ExposureTracker.getCount(u28.lifecycleKey, u28.window)
                                local handle = u28.handle
                                local slotId = u28.slotId
                                local lifecycleKey = u28.lifecycleKey
                                local window = u28.window

                                return (("maxImpressions reached: handle=%* slotId=%* lifecycleKey=%* count=%* maxImpressions=%* window=%*"):format(handle, slotId, lifecycleKey, v1, maxImpressions, if typeof(window) ~= "table" then window else ("rolling:%*s"):format(window.seconds)))
                            end)

                            removeEntry(u28)

                            v2 = true
                        end
                    end
                elseif a3.type == "dismissed" then
                    removeEntry(u28)
                end

                if FFlagEnableNotificationsOrchestratorUnifiedLogging then
                    local reason = nil
                    local actionId = nil

                    if a3.type == "dismissed" then
                        reason = a3.reason
                    elseif a3.type == "activated" then
                        actionId = a3.actionId
                    end

                    local u83 = {
                        slot = u28.slotId,
                        eventType = a3.type,
                        reason = reason,
                        actionId = actionId,
                        handle = u28.handle,
                        lifecycleKey = u28.lifecycleKey,
                        source = u28.source,
                        itemId = u28.itemId,
                        itemType = u28.itemType,
                    }
                    pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u83 (val)
                        require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u83)
                    end)

                    if v2 then
                        local u101 = {
                            eventType = "capReached",
                            slot = u28.slotId,
                            handle = u28.handle,
                            lifecycleKey = u28.lifecycleKey,
                            source = u28.source,
                            itemId = u28.itemId,
                            itemType = u28.itemType,
                        }
                        pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u101 (val)
                            require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u101)
                        end)
                    end
                end

                return
            end

            OrchestratorDebugLogger.logLazy(function() -- Line: 507; upvalues: a1 (val), a2 (val), a3 (val)
                return (("report ignored: slot=%* key=%* event=%*"):format(a1, a2, a3.type))
            end)
        end,
        getActiveForSlot = function(a1) -- Line: 149; upvalues: u0 (val), createSessionScopedSignal (upval)
            local v1
            local v2 = u0[a1]

            if v2 == nil then
                local v3, v4 = createSessionScopedSignal(nil)
                local v5 = {getActive = v3, setActive = v4}
                u0[a1] = v5
                v1 = v5
            else
                v1 = v2
            end

            return v1.getActive
        end,
        setInExperienceShopOpen = function(a1)
            -- Line: 441
            -- upvalues: LocalUserIdStore (upval), u8 (ref), u1 (val), u2 (val), u9 (ref), removeEntry (val)
            -- upvalues: FFlagEnableNotificationsOrchestratorUnifiedLogging (upval), NotificationsOrchestrator (upval)
            -- types: a1: boolean
            local v1 = LocalUserIdStore.getCurrentUserId(false)

            if v1 ~= u8 then
                u8 = v1
                table.clear(u1)
                table.clear(u2)
            end

            if u9 == a1 then
                return
            end

            u9 = a1

            if not a1 then
                return
            end

            v1 = {}

            for i, j in u1 do
                if j.suppressWhileInExperienceShopOpen then
                    table.insert(v1, j)
                end
            end

            for k, n in v1 do
                if u1[n.handle] ~= nil then
                    removeEntry(n)

                    if FFlagEnableNotificationsOrchestratorUnifiedLogging then
                        local u43 = {eventType = "suppressed"}
                        u43.slot = n.slotId
                        u43.handle = n.handle
                        u43.lifecycleKey = n.lifecycleKey
                        u43.source = n.source
                        u43.itemId = n.itemId
                        u43.itemType = n.itemType

                        pcall(function() -- Line: 81; upvalues: NotificationsOrchestrator (upval), u43 (val)
                            require(NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent).send(u43)
                        end)
                    end
                end
            end
        end,
    }
end