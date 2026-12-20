-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.store.GetWhatsNewStore.createWhatsNewStore
-- Decompile time: 153.29 ms

local findCloseActionKeyForScope, findGatewayTipByOpenActionKey
local _DateTime = DateTime
local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local Enums = require(WhatsNew.Enums)
local EntryStorage = require(WhatsNew.storage.EntryStorage)
local FFlagWhatsNewCompleteOnOpenAction = require(WhatsNew.Flags.FFlagWhatsNewCompleteOnOpenAction)
local Signals = require(Parent.Signals)

require(WhatsNew.Types)

local WhatsNewTelemetry = require(WhatsNew.telemetry.WhatsNewTelemetry)
local LoadWhatsNewRegistry = require(WhatsNew.registry.LoadWhatsNewRegistry)

require(WhatsNew.registry.ScopeActions)

local function createIdleState(a1) -- Line: 31; upvalues: Enums (val); types: a1: string
    return {
        globalTotalSteps = 0,
        currentTipIndex = 0,
        screenScopeId = a1,
        scopeStack = {},
        surface = Enums.WhatsNewSurface.Idle,
    }
end

local function hasBeenSeen(a1) -- Line: 46; upvalues: EntryStorage (val); types: a1: string
    local v1 = EntryStorage.getEntries()[a1]
    local v2 = false

    if v1 ~= nil then
        v2 = v1.seen ~= nil
    end

    return v2
end

local function isEligibleForNewSession(a1) -- Line: 52; upvalues: EntryStorage (val)
    local toShow = a1.toShow

    if toShow then
        local id = a1.id
        local v1 = EntryStorage.getEntries()[id]
        local v2 = false

        if v1 ~= nil then
            v2 = v1.seen ~= nil
        end

        toShow = not v2
    end

    return toShow
end

local function countEligibleTips(a1) -- Line: 56; upvalues: EntryStorage (val)
    local id, toShow, v1, v2
    local v3 = 0
    local v4 = nil
    local v5 = nil

    for i, j in a1.tourTips, v4, v5 do
        toShow = j.toShow

        if toShow then
            id = j.id
            v1 = EntryStorage.getEntries()[id]
            v2 = false

            if v1 ~= nil then
                v2 = v1.seen ~= nil
            end

            toShow = not v2
        end

        if toShow then
            v3 = v3 + j.stepCount
        end
    end

    return v3
end

local function tourHasEligibleRootTips(a1) -- Line: 67; upvalues: EntryStorage (val)
    local id, toShow, v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in a1.tourTips, v3, v4 do
        toShow = j.toShow

        if toShow then
            id = j.id
            v1 = EntryStorage.getEntries()[id]
            v2 = false

            if v1 ~= nil then
                v2 = v1.seen ~= nil
            end

            toShow = not v2
        end

        if toShow then
            return true
        end
    end

    return false
end

local function findFirstEligibleTipIndex(a1) -- Line: 76; upvalues: EntryStorage (val)
    local id, toShow, v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in a1.tourTips, v3, v4 do
        toShow = j.toShow

        if toShow then
            id = j.id
            v1 = EntryStorage.getEntries()[id]
            v2 = false

            if v1 ~= nil then
                v2 = v1.seen ~= nil
            end

            toShow = not v2
        end

        if toShow then
            return i
        end
    end

    return nil
end

local function findNextVisibleTipIndexFrom(a1, a2) -- Line: 86; types: a2: number
    local v1 = #a1.tourTips

    for i = a2, v1 do
        if a1.tourTips[i].toShow then
            return i
        end
    end

    return nil
end

local function findPreviousVisibleTipIndexFrom(a1, a2) -- Line: 95; types: a2: number
    for i = a2, 1, -1 do
        if a1.tourTips[i].toShow then
            return i
        end
    end

    return nil
end

function findGatewayTipByOpenActionKey(a1, a2)
    -- Line: 104
    -- upvalues: findGatewayTipByOpenActionKey (val)
    -- types: a2: string
    local gateway, v1
    local v2 = nil
    local v3 = nil
    local v4 = a2

    for i, j in a1.tourTips, v2, v3 do
        gateway = j.gateway

        if gateway ~= nil and gateway.openActionKey == v4 then
            return j
        end

        if gateway ~= nil then
            v1 = findGatewayTipByOpenActionKey(gateway.scope, v4)

            if v1 ~= nil then
                return v1
            end
        end
    end

    return nil
end

function findCloseActionKeyForScope(a1, a2)
    -- Line: 120
    -- upvalues: findCloseActionKeyForScope (val)
    -- types: a2: string
    local gateway, v1

    for i, j in a1.tourTips do
        gateway = j.gateway

        if gateway ~= nil then
            if gateway.scope.id == a2 then
                return gateway.closeActionKey
            end

            v1 = findCloseActionKeyForScope(gateway.scope, a2)

            if v1 ~= nil then
                return v1
            end
        end
    end

    return nil
end

local function getCloseActionKeyForFrame(a1) -- Line: 136
    local v1 = a1.parentScopeTour.tourTips[a1.parentTipIndex]
    local gateway = v1.gateway
    local v2 = ("parent tip '%*' is missing gateway for scope stack frame"):format(v1.id)

    assert(gateway ~= nil, v2)

    return gateway.closeActionKey
end

local function popScopeStack(a1) -- Line: 144; types: a1: table
    local v1 = a1[#a1]
    local v2 = table.clone(a1)

    table.remove(v2)

    return v1, v2
end

local function markEntrySeen(a1) -- Line: 151; upvalues: EntryStorage (val), _DateTime (val); types: a1: string
    EntryStorage.markSeen(a1, _DateTime.now():ToIsoDate())
end

local function markTipsSeenFromCurrent(a1, a2, a3)
    -- Line: 155
    -- upvalues: EntryStorage (val), _DateTime (val), WhatsNewTelemetry (val)
    -- types: a2: string
    local SKIP, id_2, logTourtipInteraction, v1, v2
    local v3 = false

    local function runtimeStateForTip(a1) -- Line: 162; upvalues: a3 (val)
        local v1 = table.clone(a3)
        v1.currentEntry = a1

        return v1
    end

    local v4 = nil
    local v5 = nil

    for i, j in a1.tourTips, v4, v5 do
        if j.id == a2 then
            v3 = true
        end

        if v3 then
            EntryStorage.markSeen(j.id, _DateTime.now():ToIsoDate())

            if not v1 then
                logTourtipInteraction = WhatsNewTelemetry.logTourtipInteraction
                SKIP = WhatsNewTelemetry.InteractionType.SKIP
                id_2 = j.id
                v2 = table.clone(a3)
                v2.currentEntry = j

                logTourtipInteraction(SKIP, id_2, nil, v2, WhatsNewTelemetry.SkipReason.TOUR_ENDED_EARLY)
            end
        end
    end
end

return function()
    -- Line: 188
    -- upvalues: Signals (val), createIdleState (val), Enums (val), WhatsNewTelemetry (val)
    -- upvalues: markTipsSeenFromCurrent (val), LoadWhatsNewRegistry (val), findCloseActionKeyForScope (val)
    -- upvalues: EntryStorage (val), findGatewayTipByOpenActionKey (val), FFlagWhatsNewCompleteOnOpenAction (val)
    -- upvalues: _DateTime (val)
    local u0 = nil
    local u1 = nil
    local u2 = false

    local function assertInitialized() -- Line: 193; upvalues: u2 (ref), u0 (ref), u1 (ref)
        local v1 = u2

        if v1 then
            v1 = false

            if u0 ~= nil then
                v1 = u1 ~= nil
            end
        end

        assert(v1, "WhatsNew store not initialized. Call initialize first.")
    end

    local function getRootTourAndScopeActions() -- Line: 197; upvalues: u2 (ref), u0 (ref), u1 (ref)
        local v1 = u2

        if v1 then
            v1 = false

            if u0 ~= nil then
                v1 = u1 ~= nil
            end
        end

        assert(v1, "WhatsNew store not initialized. Call initialize first.")

        return u0, u1
    end

    local u5 = {}
    local u11, u12 = Signals.createSignal((createIdleState("")))

    local function resolveSurfaceForAnchor(a1) -- Line: 205; upvalues: u5 (val), Enums (upval); types: a1: string
        local v1 = u5[a1]

        if v1 ~= nil and v1.isReady then
            return Enums.WhatsNewSurface.TourTip
        end

        return Enums.WhatsNewSurface.WaitingForAnchor
    end

    local function refreshSurfaceForCurrentEntry()
        -- Line: 213
        -- upvalues: u11 (val), u12 (val), u5 (val), Enums (upval)
        local v1 = u11(false)
        local currentEntry = v1.currentEntry

        if currentEntry == nil then
            return
        end

        local v2 = {
            scopeStack = v1.scopeStack,
            screenScopeId = v1.screenScopeId,
            activeTourType = v1.activeTourType,
            globalTotalSteps = v1.globalTotalSteps,
            globalStepIndex = v1.globalStepIndex,
            currentScopeTour = v1.currentScopeTour,
            currentEntry = currentEntry,
            currentTipIndex = v1.currentTipIndex,
        }
        local v3 = u5[currentEntry.anchorId]
        local TourTip = if v3 == nil then
            Enums.WhatsNewSurface.WaitingForAnchor
        else
            if not v3.isReady then
                Enums.WhatsNewSurface.WaitingForAnchor
            else
                Enums.WhatsNewSurface.TourTip
        v2.surface = TourTip

        u12(v2)
    end

    local function showTipAt(a1, a2, a3, a4)
        -- Line: 232
        -- upvalues: u11 (val), u12 (val), u5 (val), Enums (upval)
        -- types: a2: number, a4: table
        local v1 = u11(false)
        local v2 = {}
        local screenScopeId = a4.screenScopeId or v1.screenScopeId
        v2.screenScopeId = screenScopeId
        local activeTourType = if a4.activeTourType == nil then
            v1.activeTourType
        else
            a4.activeTourType
        v2.activeTourType = activeTourType
        local globalTotalSteps = a4.globalTotalSteps or v1.globalTotalSteps
        v2.globalTotalSteps = globalTotalSteps
        local globalStepIndex = if a4.globalStepIndex == nil then
            v1.globalStepIndex
        else
            a4.globalStepIndex
        v2.globalStepIndex = globalStepIndex
        v2.currentScopeTour = a1
        v2.currentEntry = a3
        v2.currentTipIndex = a2
        local scopeStack = a4.scopeStack or v1.scopeStack
        v2.scopeStack = scopeStack
        local v3 = u5[a3.anchorId]
        local TourTip = if v3 == nil then
            Enums.WhatsNewSurface.WaitingForAnchor
        else
            if not v3.isReady then
                Enums.WhatsNewSurface.WaitingForAnchor
            else
                Enums.WhatsNewSurface.TourTip
        v2.surface = TourTip

        u12(v2)
    end

    local function resetToIdle() -- Line: 258; upvalues: u12 (val), createIdleState (upval), u11 (val)
        u12((createIdleState(u11(false).screenScopeId)))
    end

    local u18 = false

    local function invokeCloseAction(a1, a2) -- Line: 278; upvalues: u18 (ref); types: a2: string
        u18 = true
        local success, err = pcall(function() -- Line: 280; upvalues: a1 (val), a2 (val)
            a1:invoke(a2)
        end)
        u18 = false

        if not success then
            error(err)
        end
    end

    local function exitNestedScope(a1, a2) -- Line: 289; upvalues: u18 (ref); types: a2: table
        local v1 = a2[#a2]
        local v2 = table.clone(a2)

        table.remove(v2)

        local v3 = v1
        local v4 = v2
        v2 = v3.parentScopeTour.tourTips[v3.parentTipIndex]
        local gateway = v2.gateway
        local v5 = ("parent tip '%*' is missing gateway for scope stack frame"):format(v2.id)

        assert(gateway ~= nil, v5)

        local closeActionKey = gateway.closeActionKey
        u18 = true
        local success, err = pcall(function() -- Line: 280; upvalues: a1 (val), closeActionKey (val)
            a1:invoke(closeActionKey)
        end)
        u18 = false

        if not success then
            error(err)
        end

        return v3, v4
    end

    local function markActiveScopeEndedEarly(a1)
        -- Line: 298
        -- upvalues: WhatsNewTelemetry (upval), markTipsSeenFromCurrent (upval)
        if a1.currentEntry ~= nil then
            WhatsNewTelemetry.logTourtipInteraction(WhatsNewTelemetry.InteractionType.DISMISS, a1.currentEntry.id, WhatsNewTelemetry.Button.CLOSE, a1)
        end

        local currentScopeTour = a1.currentScopeTour
        local currentEntry = a1.currentEntry

        if currentScopeTour ~= nil and currentEntry ~= nil then
            markTipsSeenFromCurrent(currentScopeTour, currentEntry.id, a1)
        end

        WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_STOPPED, a1, WhatsNewTelemetry.StopReason.DISMISS)
    end

    local function completeTour(a1)
        -- Line: 322
        -- upvalues: u11 (val), Enums (upval), markActiveScopeEndedEarly (val), u2 (ref), u0 (ref), u1 (ref)
        -- upvalues: WhatsNewTelemetry (upval), u18 (ref), showTipAt (val), u12 (val), createIdleState (upval)
        -- upvalues: LoadWhatsNewRegistry (upval), findCloseActionKeyForScope (upval)
        local err, gateway, parentScopeTour, success, v1, v2, v3, v4, v5, v6, v7
        local v8 = u11(false)

        if v8.surface == Enums.WhatsNewSurface.Idle then
            return
        end

        local v9 = false

        if a1 ~= nil then
            v9 = a1.earlyDismiss == true
        end

        if v9 then
            markActiveScopeEndedEarly(v8)
        end

        local scopeStack = v8.scopeStack
        local v10 = u2

        if v10 then
            v10 = false

            if u0 ~= nil then
                v10 = u1 ~= nil
            end
        end

        assert(v10, "WhatsNew store not initialized. Call initialize first.")

        local u158 = u1

        if not (#scopeStack > 0) then
            if not v9 then
                WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_COMPLETED, v8)
            end

            local currentScopeTour = v8.currentScopeTour

            if currentScopeTour ~= nil and v8.activeTourType ~= nil and v8.screenScopeId ~= "" then
                v1 = u2

                if v1 then
                    v1 = false

                    if u0 ~= nil then
                        v1 = u1 ~= nil
                    end
                end

                assert(v1, "WhatsNew store not initialized. Call initialize first.")

                v7 = u0[LoadWhatsNewRegistry.makeRootTourKey(v8.screenScopeId, v8.activeTourType)]

                if v7 ~= nil then
                    local u202 = findCloseActionKeyForScope(v7.scopeTree, currentScopeTour.id)

                    if u202 ~= nil then
                        u18 = true
                        local success_2, err_2 = pcall(function() -- Line: 280; upvalues: u158 (val), u202 (val)
                            u158:invoke(u202)
                        end)
                        u18 = false

                        if not success_2 then
                            error(err_2)
                        end
                    end
                end
            end

            u12((createIdleState(u11(false).screenScopeId)))

            return
        end

        if not v9 then
            WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_COMPLETED, v8)
        end

        while #scopeStack > 0 do
            v2 = scopeStack[#scopeStack]
            v3 = table.clone(scopeStack)

            table.remove(v3)

            v7 = v2
            v1 = v3
            v3 = v7.parentScopeTour.tourTips[v7.parentTipIndex]
            gateway = v3.gateway
            v4 = ("parent tip '%*' is missing gateway for scope stack frame"):format(v3.id)

            assert(gateway ~= nil, v4)

            local closeActionKey = gateway.closeActionKey
            u18 = true
            success, err = pcall(function() -- Line: 280; upvalues: u158 (val), closeActionKey (val)
                u158:invoke(closeActionKey)
            end)
            u18 = false

            if not success then
                error(err)
            end

            v5 = v7
            scopeStack = v1
            parentScopeTour = v5.parentScopeTour
            v1 = v5.parentTipIndex + 1
            v2 = #parentScopeTour.tourTips

            for i = v1, v2 do
                if parentScopeTour.tourTips[i].toShow then
                    v6 = i

                    if v6 ~= nil then
                        showTipAt(
                            v5.parentScopeTour,
                            v6,
                            v5.parentScopeTour.tourTips[v6],
                            {
                                scopeStack = scopeStack,
                                globalStepIndex = v5.parentGlobalStepIndex + 1,
                                globalTotalSteps = v5.parentGlobalTotalSteps,
                            }
                        )
                        return
                    end

                    v1 = {
                        screenScopeId = v8.screenScopeId,
                        activeTourType = v8.activeTourType,
                        globalTotalSteps = v5.parentGlobalTotalSteps,
                        globalStepIndex = v5.parentGlobalStepIndex,
                        currentScopeTour = v5.parentScopeTour,
                        currentEntry = v5.parentScopeTour.tourTips[v5.parentTipIndex],
                        currentTipIndex = v5.parentTipIndex,
                        scopeStack = scopeStack,
                        surface = v8.surface,
                    }
                    WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_COMPLETED, v1)
                    break
                end
            end

            v6 = nil

            if v6 ~= nil then
                showTipAt(
                    v5.parentScopeTour,
                    v6,
                    v5.parentScopeTour.tourTips[v6],
                    {
                        scopeStack = scopeStack,
                        globalStepIndex = v5.parentGlobalStepIndex + 1,
                        globalTotalSteps = v5.parentGlobalTotalSteps,
                    }
                )
                return
            end

            v1 = {
                screenScopeId = v8.screenScopeId,
                activeTourType = v8.activeTourType,
                globalTotalSteps = v5.parentGlobalTotalSteps,
                globalStepIndex = v5.parentGlobalStepIndex,
                currentScopeTour = v5.parentScopeTour,
                currentEntry = v5.parentScopeTour.tourTips[v5.parentTipIndex],
                currentTipIndex = v5.parentTipIndex,
                scopeStack = scopeStack,
                surface = v8.surface,
            }
            WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_COMPLETED, v1)
        end

        u12((createIdleState(u11(false).screenScopeId)))
    end

    local function startTour(a1, a2)
        -- Line: 396
        -- upvalues: u2 (ref), u0 (ref), u1 (ref), LoadWhatsNewRegistry (upval), EntryStorage (upval), showTipAt (val)
        -- upvalues: WhatsNewTelemetry (upval), u11 (val)
        -- types: a1: string
        local id, id_2, scopeTree, toShow, toShow_2, v1, v2, v3, v4, v5, v6, v7, v8, v9
        local v10 = u2

        if v10 then
            v10 = false

            if u0 ~= nil then
                v10 = u1 ~= nil
            end
        end

        assert(v10, "WhatsNew store not initialized. Call initialize first.")

        v10 = u0[LoadWhatsNewRegistry.makeRootTourKey(a1, a2)]

        if v10 == nil then
            return
        end

        local tourTips = v10.scopeTree.tourTips
        local v11 = nil
        local v12 = nil
        local v13, v14 = a1, a2

        for i, j in tourTips, v11, v12 do
            toShow = j.toShow

            if toShow then
                id_2 = j.id
                v5 = EntryStorage.getEntries()[id_2]
                v3 = false

                if v5 ~= nil then
                    v3 = v5.seen ~= nil
                end

                toShow = not v3
            end

            if toShow then
                if i == nil then
                    return
                end

                v9 = v10.scopeTree.tourTips[v8]
                scopeTree = v10.scopeTree
                v1 = {globalStepIndex = 0, screenScopeId = v13, activeTourType = v14}
                v2 = 0
                v4 = nil
                v5 = nil

                for k, n in v10.scopeTree.tourTips, v4, v5 do
                    toShow_2 = n.toShow

                    if toShow_2 then
                        id = n.id
                        v7 = EntryStorage.getEntries()[id]
                        v6 = false

                        if v7 ~= nil then
                            v6 = v7.seen ~= nil
                        end

                        toShow_2 = not v6
                    end

                    if toShow_2 then
                        v2 = v2 + n.stepCount
                    end
                end

                v1.globalTotalSteps = v2
                v1.scopeStack = {}

                showTipAt(scopeTree, v8, v9, v1)
                WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_STARTED, u11(false), nil, WhatsNewTelemetry.StartContext.ROOT)

                return
            end
        end

        if true then
            return
        end

        v9 = v10.scopeTree.tourTips[v8]
        scopeTree = v10.scopeTree
        v1 = {globalStepIndex = 0, screenScopeId = v13, activeTourType = v14}
        v2 = 0
        v4 = nil
        v5 = nil

        for m, i5 in v10.scopeTree.tourTips, v4, v5 do
            toShow_2 = i5.toShow

            if toShow_2 then
                id = i5.id
                v7 = EntryStorage.getEntries()[id]
                v6 = false

                if v7 ~= nil then
                    v6 = v7.seen ~= nil
                end

                toShow_2 = not v6
            end

            if toShow_2 then
                v2 = v2 + i5.stepCount
            end
        end

        v1.globalTotalSteps = v2
        v1.scopeStack = {}

        showTipAt(scopeTree, v8, v9, v1)
        WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_STARTED, u11(false), nil, WhatsNewTelemetry.StartContext.ROOT)
    end

    local function tryStartTour(a1, a2)
        -- Line: 425
        -- upvalues: u2 (ref), u0 (ref), u1 (ref), LoadWhatsNewRegistry (upval), EntryStorage (upval), startTour (val)
        -- types: a1: string
        local v1 = u2

        if v1 then
            v1 = false

            if u0 ~= nil then
                v1 = u1 ~= nil
            end
        end

        assert(v1, "WhatsNew store not initialized. Call initialize first.")

        local v2 = u0[LoadWhatsNewRegistry.makeRootTourKey(a1, a2)]

        if v2 ~= nil then
            local id, toShow, v3, v4
            local tourTips = v2.scopeTree.tourTips
            local v5 = nil
            local v6 = nil
            local v7, v8 = a1, a2

            for i, j in tourTips, v5, v6 do
                toShow = j.toShow

                if toShow then
                    id = j.id
                    v4 = EntryStorage.getEntries()[id]
                    v3 = false

                    if v4 ~= nil then
                        v3 = v4.seen ~= nil
                    end

                    toShow = not v3
                end

                if toShow then
                    if false then
                        return false
                    end

                    startTour(v7, v8)

                    return true
                end
            end

            if false then
                startTour(v7, v8)
                return true
            end
        end

        return false
    end

    local u30 = false

    local function tryEnterNestedScope(a1)
        -- Line: 511
        -- upvalues: u30 (ref), u11 (val), Enums (upval), EntryStorage (upval), showTipAt (val)
        -- upvalues: WhatsNewTelemetry (upval)
        -- types: a1: table
        if u30 then
            return false
        end

        local u5 = u11(false)

        if u5.surface ~= Enums.WhatsNewSurface.Idle
            and u5.currentEntry ~= nil
            and u5.currentScopeTour ~= nil
            and u5.globalStepIndex ~= nil then
            local err, id, success, toShow, u31, v1, v2
            local currentEntry = u5.currentEntry
            local currentScopeTour = u5.currentScopeTour
            local gateway = currentEntry.gateway

            if gateway == nil then
                return false
            end

            if a1.openActionKey ~= nil and gateway.openActionKey ~= a1.openActionKey then
                return false
            end

            local scope = gateway.scope
            local v3 = nil
            local v4 = nil

            for i, j in scope.tourTips, v3, v4 do
                toShow = j.toShow

                if toShow then
                    id = j.id
                    v2 = EntryStorage.getEntries()[id]
                    v1 = false

                    if v2 ~= nil then
                        v1 = v2.seen ~= nil
                    end

                    toShow = not v1
                end

                if toShow then
                    u31 = i

                    if u31 == nil then
                        return false
                    end

                    u30 = true
                    success, err = pcall(function()
                        -- Line: 542
                        -- upvalues: u5 (val), currentScopeTour (val), scope (val), u31 (val), showTipAt (upval)
                        -- upvalues: EntryStorage (upval), WhatsNewTelemetry (upval), u11 (upval)
                        local id, toShow, v1, v2
                        local v3 = table.clone(u5.scopeStack)

                        table.insert(
                            v3,
                            {
                                parentTipIndex = u5.currentTipIndex,
                                parentScopeTour = currentScopeTour,
                                parentGlobalStepIndex = u5.globalStepIndex,
                                parentGlobalTotalSteps = u5.globalTotalSteps,
                            }
                        )

                        local v4 = scope.tourTips[u31]
                        local v5 = showTipAt
                        local v6 = {globalStepIndex = 0, scopeStack = v3}
                        local v7 = 0
                        local v8 = nil
                        local v9 = nil

                        for i, j in scope.tourTips, v8, v9 do
                            toShow = j.toShow

                            if toShow then
                                id = j.id
                                v2 = EntryStorage.getEntries()[id]
                                v1 = false

                                if v2 ~= nil then
                                    v1 = v2.seen ~= nil
                                end

                                toShow = not v1
                            end

                            if toShow then
                                v7 = v7 + j.stepCount
                            end
                        end

                        v6.globalTotalSteps = v7
                        v5(scope, u31, v4, v6)
                        WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_STARTED, u11(false), nil, WhatsNewTelemetry.StartContext.GATEWAY)
                    end)
                    u30 = false

                    if not success then
                        error(err)
                    end

                    return true
                end
            end

            u31 = nil

            if u31 == nil then
                return false
            end

            u30 = true
            success, err = pcall(function()
                -- Line: 542
                -- upvalues: u5 (val), currentScopeTour (val), scope (val), u31 (val), showTipAt (upval)
                -- upvalues: EntryStorage (upval), WhatsNewTelemetry (upval), u11 (upval)
                local id, toShow, v1, v2
                local v3 = table.clone(u5.scopeStack)

                table.insert(
                    v3,
                    {
                        parentTipIndex = u5.currentTipIndex,
                        parentScopeTour = currentScopeTour,
                        parentGlobalStepIndex = u5.globalStepIndex,
                        parentGlobalTotalSteps = u5.globalTotalSteps,
                    }
                )

                local v4 = scope.tourTips[u31]
                local v5 = showTipAt
                local v6 = {globalStepIndex = 0, scopeStack = v3}
                local v7 = 0
                local v8 = nil
                local v9 = nil

                for i, j in scope.tourTips, v8, v9 do
                    toShow = j.toShow

                    if toShow then
                        id = j.id
                        v2 = EntryStorage.getEntries()[id]
                        v1 = false

                        if v2 ~= nil then
                            v1 = v2.seen ~= nil
                        end

                        toShow = not v1
                    end

                    if toShow then
                        v7 = v7 + j.stepCount
                    end
                end

                v6.globalTotalSteps = v7
                v5(scope, u31, v4, v6)
                WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_STARTED, u11(false), nil, WhatsNewTelemetry.StartContext.GATEWAY)
            end)
            u30 = false

            if not success then
                error(err)
            end

            return true
        end

        return false
    end

    local function tryStartNestedFromIdle(a1)
        -- Line: 571
        -- upvalues: u11 (val), u2 (ref), u0 (ref), u1 (ref), Enums (upval), LoadWhatsNewRegistry (upval)
        -- upvalues: findGatewayTipByOpenActionKey (upval), EntryStorage (upval), showTipAt (val)
        -- upvalues: WhatsNewTelemetry (upval)
        -- types: a1: string
        local gateway, id, id_2, scope, toShow, toShow_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
        local screenScopeId = u11(false).screenScopeId

        if screenScopeId == "" then
            return false
        end

        local v13 = u2

        if v13 then
            v13 = false

            if u0 ~= nil then
                v13 = u1 ~= nil
            end
        end

        assert(v13, "WhatsNew store not initialized. Call initialize first.")

        v13 = nil
        local v14 = nil

        for i, j in Enums.TourTypeList, v13, v14 do
            v1 = u0[LoadWhatsNewRegistry.makeRootTourKey(screenScopeId, j)]

            if v1 ~= nil then
                v2 = findGatewayTipByOpenActionKey(v1.scopeTree, a1)
                gateway = if v2 == nil then nil else v2.gateway

                if gateway ~= nil then
                    scope = gateway.scope
                    v4 = nil
                    v5 = nil

                    for k, n in scope.tourTips, v4, v5 do
                        toShow = n.toShow

                        if toShow then
                            id_2 = n.id
                            v10 = EntryStorage.getEntries()[id_2]
                            v8 = false

                            if v10 ~= nil then
                                v8 = v10.seen ~= nil
                            end

                            toShow = not v8
                        end

                        if toShow then
                            if k == nil then
                                break
                            end

                            v6 = scope.tourTips[v3]
                            v7 = {globalStepIndex = 0, screenScopeId = screenScopeId, activeTourType = j}
                            v7.scopeStack = {}
                            v8 = 0
                            v9 = nil
                            v10 = nil

                            for m, i5 in scope.tourTips, v9, v10 do
                                toShow_2 = i5.toShow

                                if toShow_2 then
                                    id = i5.id
                                    v12 = EntryStorage.getEntries()[id]
                                    v11 = false

                                    if v12 ~= nil then
                                        v11 = v12.seen ~= nil
                                    end

                                    toShow_2 = not v11
                                end

                                if toShow_2 then
                                    v8 = v8 + i5.stepCount
                                end
                            end

                            v7.globalTotalSteps = v8
                            showTipAt(scope, v3, v6, v7)
                            WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_STARTED, u11(false), nil, WhatsNewTelemetry.StartContext.IDLE)

                            return true
                        end
                    end

                    v3 = nil

                    if v3 ~= nil then
                        v6 = scope.tourTips[v3]
                        v7 = {globalStepIndex = 0, screenScopeId = screenScopeId, activeTourType = j}
                        v7.scopeStack = {}
                        v8 = 0
                        v9 = nil
                        v10 = nil

                        for i6, i7 in scope.tourTips, v9, v10 do
                            toShow_2 = i7.toShow

                            if toShow_2 then
                                id = i7.id
                                v12 = EntryStorage.getEntries()[id]
                                v11 = false

                                if v12 ~= nil then
                                    v11 = v12.seen ~= nil
                                end

                                toShow_2 = not v11
                            end

                            if toShow_2 then
                                v8 = v8 + i7.stepCount
                            end
                        end

                        v7.globalTotalSteps = v8
                        showTipAt(scope, v3, v6, v7)
                        WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_STARTED, u11(false), nil, WhatsNewTelemetry.StartContext.IDLE)

                        return true
                    end
                end
            end
        end

        return false
    end

    local function notifyScopeOpened(a1)
        -- Line: 611
        -- upvalues: u11 (val), Enums (upval), tryStartNestedFromIdle (val), FFlagWhatsNewCompleteOnOpenAction (upval)
        -- upvalues: EntryStorage (upval), _DateTime (upval), showTipAt (val), completeTour (val)
        -- upvalues: tryEnterNestedScope (val)
        -- types: a1: string
        local v1
        local v2 = u11(false)

        if v2.surface == Enums.WhatsNewSurface.Idle then
            tryStartNestedFromIdle(a1)
            return
        end

        if v2.currentEntry == nil then
            return
        end

        local currentEntry = v2.currentEntry

        if FFlagWhatsNewCompleteOnOpenAction and currentEntry.completeOnOpenActionKey == a1 then
            local id_2 = currentEntry.id
            EntryStorage.markSeen(id_2, _DateTime.now():ToIsoDate())

            local currentScopeTour = v2.currentScopeTour
            local v3 = if v2.globalStepIndex == nil then nil else v2.globalStepIndex + 1

            if currentScopeTour ~= nil and v3 ~= nil and v3 < v2.globalTotalSteps then
                local v4
                local v5 = v2.currentTipIndex + 1
                v1 = #currentScopeTour.tourTips

                for i = v5, v1 do
                    if currentScopeTour.tourTips[i].toShow then
                        v4 = i

                        if v4 ~= nil then
                            showTipAt(
                                currentScopeTour,
                                v4,
                                currentScopeTour.tourTips[v4],
                                {globalStepIndex = v3}
                            )
                            return
                        end

                        completeTour()

                        return
                    end
                end

                v4 = nil

                if v4 ~= nil then
                    showTipAt(
                        currentScopeTour,
                        v4,
                        currentScopeTour.tourTips[v4],
                        {globalStepIndex = v3}
                    )
                    return
                end
            end

            completeTour()

            return
        end

        local gateway = currentEntry.gateway

        if gateway ~= nil and gateway.openActionKey == a1 then
            local id, id_3, toShow, v6, v7

            if v2.currentScopeTour ~= nil
                and v2.currentScopeTour.id == gateway.scope.id then
                return
            end

            v1 = nil
            local v8 = nil
            local v9 = a1

            for j, k in gateway.scope.tourTips, v1, v8 do
                toShow = k.toShow

                if toShow then
                    id = k.id
                    v7 = EntryStorage.getEntries()[id]
                    v6 = false

                    if v7 ~= nil then
                        v6 = v7.seen ~= nil
                    end

                    toShow = not v6
                end

                if toShow then
                    if j == nil then
                        return
                    end

                    id_3 = currentEntry.id
                    EntryStorage.markSeen(id_3, _DateTime.now():ToIsoDate())
                    tryEnterNestedScope({openActionKey = v9})

                    return
                end
            end

            if true then
                return
            end

            id_3 = currentEntry.id
            EntryStorage.markSeen(id_3, _DateTime.now():ToIsoDate())
            tryEnterNestedScope({openActionKey = v9})
        end
    end

    local function notifyScopeClosed(a1)
        -- Line: 661
        -- upvalues: u11 (val), u18 (ref), u30 (ref), Enums (upval), completeTour (val), u2 (ref), u0 (ref), u1 (ref)
        -- upvalues: LoadWhatsNewRegistry (upval), findCloseActionKeyForScope (upval)
        -- types: a1: string
        local v1 = u11(false)

        if not u18 and not u30 and v1.surface ~= Enums.WhatsNewSurface.Idle then
            local scopeStack = v1.scopeStack
            local v2 = scopeStack[#scopeStack]

            if v2 ~= nil then
                local v3 = v2.parentScopeTour.tourTips[v2.parentTipIndex]
                local gateway = v3.gateway
                local v4 = ("parent tip '%*' is missing gateway for scope stack frame"):format(v3.id)

                assert(gateway ~= nil, v4)

                if gateway.closeActionKey ~= a1 then
                    return
                end

                completeTour({earlyDismiss = true})

                return
            end

            local currentScopeTour = v1.currentScopeTour

            if currentScopeTour ~= nil and v1.activeTourType ~= nil and v1.screenScopeId ~= "" then
                local v5 = u2

                if v5 then
                    v5 = false

                    if u0 ~= nil then
                        v5 = u1 ~= nil
                    end
                end

                assert(v5, "WhatsNew store not initialized. Call initialize first.")

                local v6 = u0[LoadWhatsNewRegistry.makeRootTourKey(v1.screenScopeId, v1.activeTourType)]

                if v6 == nil
                    or findCloseActionKeyForScope(v6.scopeTree, currentScopeTour.id) ~= a1 then
                    return
                end

                completeTour({earlyDismiss = true})
            end
        end
    end

    return {
        initialize = function(a1)
            -- Line: 772
            -- upvalues: u2 (ref), u0 (ref), u1 (ref), notifyScopeOpened (val), notifyScopeClosed (val), u11 (val)
            if u2 then
                return
            end

            u0 = a1.rootTourMap
            u1 = a1.scopeActions

            assert(u1 ~= nil, "scopeActions is required")

            u2 = true
            u1:startOpenStateWiring({
                notifyScopeOpened = notifyScopeOpened,
                notifyScopeClosed = notifyScopeClosed,
                getRuntimeStateSignal = u11,
            })
        end,
        resetForTests = function() -- Line: 787; upvalues: u1 (ref), u2 (ref), u0 (ref), u5 (val), u12 (val), createIdleState (upval)
            if u1 ~= nil then
                u1:stopOpenStateWiring()
            end

            u2 = false
            u0 = nil
            u1 = nil

            table.clear(u5)
            u12((createIdleState("")))
        end,
        getRuntimeState = function() -- Line: 802; upvalues: u11 (val)
            return u11(false)
        end,
        getRuntimeStateSignal = u11,
        getCurrentScope = function() -- Line: 808; upvalues: u11 (val)
            return u11(false).currentScopeTour
        end,
        getCurrentEntry = function() -- Line: 812; upvalues: u11 (val)
            return u11(false).currentEntry
        end,
        getGlobalStepIndex = function() -- Line: 816; upvalues: u11 (val)
            return u11(false).globalStepIndex
        end,
        getGlobalTotalSteps = function() -- Line: 820; upvalues: u11 (val)
            local v1 = u11(false)

            if v1.activeTourType == nil then
                return 0
            end

            return v1.globalTotalSteps
        end,
        registerAnchor = function(a1, a2)
            -- Line: 450
            -- upvalues: u5 (val), u11 (val), refreshSurfaceForCurrentEntry (val)
            -- types: a1: string
            local v1 = u5[a1]

            if v1 ~= nil and v1.ref == a2 then
                return
            end

            if v1 ~= nil and v1.ref.Parent ~= nil then
                warn((("WhatsNew anchor '%*' is already registered; replacing with new registration"):format(a1)))
            end

            u5[a1] = {isReady = false, ref = a2}
            local v2 = u11(false)

            if v2.currentEntry ~= nil and v2.currentEntry.anchorId == a1 then
                refreshSurfaceForCurrentEntry()
            end
        end,
        getAnchorRef = function(a1) -- Line: 470; upvalues: u5 (val); types: a1: string
            local v1 = u5[a1]

            if v1 == nil then
                return nil
            end

            return v1.ref
        end,
        setAnchorReady = function(a1, a2, a3)
            -- Line: 478
            -- upvalues: u5 (val), u11 (val), refreshSurfaceForCurrentEntry (val)
            -- types: a1: string, a2: boolean
            local v1 = u5[a1]

            if v1 == nil then
                return
            end

            if a3 ~= nil and v1.ref ~= a3 then
                return
            end

            v1.isReady = a2
            local v2 = u11(false)

            if v2.currentEntry ~= nil and v2.currentEntry.anchorId == a1 then
                refreshSurfaceForCurrentEntry()
            end
        end,
        unregisterAnchor = function(a1, a2)
            -- Line: 493
            -- upvalues: u5 (val), u11 (val), refreshSurfaceForCurrentEntry (val)
            -- types: a1: string
            local v1 = u5[a1]

            if v1 == nil then
                return
            end

            if a2 ~= nil and v1.ref ~= a2 then
                return
            end

            u5[a1] = nil
            local v2 = u11(false)

            if v2.currentEntry ~= nil and v2.currentEntry.anchorId == a1 then
                refreshSurfaceForCurrentEntry()
            end
        end,
        startEligibleTour = function(a1)
            -- Line: 435
            -- upvalues: u2 (ref), u0 (ref), u1 (ref), u11 (val), Enums (upval), u12 (val), createIdleState (upval)
            -- upvalues: LoadWhatsNewRegistry (upval), EntryStorage (upval), startTour (val)
            -- types: a1: string
            local id, toShow, v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = u2

            if v9 then
                v9 = false

                if u0 ~= nil then
                    v9 = u1 ~= nil
                end
            end

            assert(v9, "WhatsNew store not initialized. Call initialize first.")

            if u11(false).surface == Enums.WhatsNewSurface.Idle then
                u12((createIdleState(a1)))
            end

            v9 = nil
            local v10 = nil

            for i, j in Enums.TourTypeList, v9, v10 do
                v2 = u2

                if v2 then
                    v2 = false

                    if u0 ~= nil then
                        v2 = u1 ~= nil
                    end
                end

                assert(v2, "WhatsNew store not initialized. Call initialize first.")

                v8 = u0[LoadWhatsNewRegistry.makeRootTourKey(v1, j)]

                if v8 == nil then
                    v7 = false
                else
                    v3 = nil
                    v4 = nil

                    for k, n in v8.scopeTree.tourTips, v3, v4 do
                        toShow = n.toShow

                        if toShow then
                            id = n.id
                            v6 = EntryStorage.getEntries()[id]
                            v5 = false

                            if v6 ~= nil then
                                v5 = v6.seen ~= nil
                            end

                            toShow = not v5
                        end

                        if toShow then
                            if false then
                                v7 = false
                            else
                                startTour(v1, j)

                                v7 = true
                            end

                            if not v7 then
                                break
                            end

                            return
                        end
                    end

                    if true then
                        v7 = false
                    else
                        startTour(v1, j)

                        v7 = true
                    end
                end

                if v7 then
                    return
                end
            end
        end,
        startTour = startTour,
        stopTour = function()
            -- Line: 262
            -- upvalues: u11 (val), Enums (upval), WhatsNewTelemetry (upval), u12 (val), createIdleState (upval)
            local v1 = u11(false)

            if v1.surface ~= Enums.WhatsNewSurface.Idle then
                WhatsNewTelemetry.logTourLifecycle(WhatsNewTelemetry.LifecycleType.TOUR_STOPPED, v1, WhatsNewTelemetry.StopReason.ABORT)
            end

            u12((createIdleState(u11(false).screenScopeId)))
        end,
        next = function()
            -- Line: 696
            -- upvalues: u11 (val), Enums (upval), EntryStorage (upval), _DateTime (upval), WhatsNewTelemetry (upval)
            -- upvalues: completeTour (val), showTipAt (val)
            local v1
            local v2 = u11(false)

            if v2.surface == Enums.WhatsNewSurface.Idle then
                return
            end

            local v3 = false

            if v2.currentEntry ~= nil then
                v3 = false

                if v2.currentScopeTour ~= nil then
                    v3 = v2.globalStepIndex ~= nil
                end
            end

            assert(v3, "next() called with inconsistent active tour state")

            local currentEntry = v2.currentEntry
            local id = currentEntry.id

            EntryStorage.markSeen(id, _DateTime.now():ToIsoDate())
            WhatsNewTelemetry.logTourtipInteraction(WhatsNewTelemetry.InteractionType.CLICK, currentEntry.id, WhatsNewTelemetry.Button.NEXT, v2)

            local currentScopeTour = v2.currentScopeTour
            local v4 = v2.globalStepIndex + 1

            if v2.globalTotalSteps <= v4 then
                completeTour()
                return
            end

            local v5 = v2.currentTipIndex + 1
            local v6 = #currentScopeTour.tourTips

            for i = v5, v6 do
                if currentScopeTour.tourTips[i].toShow then
                    v1 = i

                    if v1 ~= nil then
                        showTipAt(
                            currentScopeTour,
                            v1,
                            currentScopeTour.tourTips[v1],
                            {globalStepIndex = v4}
                        )
                        return
                    end

                    completeTour()

                    return
                end
            end

            v1 = nil

            if v1 ~= nil then
                showTipAt(
                    currentScopeTour,
                    v1,
                    currentScopeTour.tourTips[v1],
                    {globalStepIndex = v4}
                )
                return
            end

            completeTour()
        end,
        back = function() -- Line: 736; upvalues: u11 (val), Enums (upval), WhatsNewTelemetry (upval), showTipAt (val)
            local v1
            local v2 = u11(false)

            if v2.surface == Enums.WhatsNewSurface.Idle then
                return
            end

            local v3 = false

            if v2.currentEntry ~= nil then
                v3 = false

                if v2.currentScopeTour ~= nil then
                    v3 = v2.globalStepIndex ~= nil
                end
            end

            assert(v3, "back() called with inconsistent active tour state")

            if v2.globalStepIndex == 0 then
                return
            end

            WhatsNewTelemetry.logTourtipInteraction(WhatsNewTelemetry.InteractionType.CLICK, v2.currentEntry.id, WhatsNewTelemetry.Button.BACK, v2)

            local currentScopeTour = v2.currentScopeTour
            v3 = v2.globalStepIndex - 1

            for i = v2.currentTipIndex - 1, 1, -1 do
                if currentScopeTour.tourTips[i].toShow then
                    v1 = i

                    if v1 ~= nil then
                        showTipAt(
                            currentScopeTour,
                            v1,
                            currentScopeTour.tourTips[v1],
                            {globalStepIndex = v3}
                        )
                        return
                    end

                    assert(false, "back() cannot resolve previous tip at globalStepIndex > 0 within current scope")

                    return
                end
            end

            v1 = nil

            if v1 ~= nil then
                showTipAt(
                    currentScopeTour,
                    v1,
                    currentScopeTour.tourTips[v1],
                    {globalStepIndex = v3}
                )
                return
            end

            assert(false, "back() cannot resolve previous tip at globalStepIndex > 0 within current scope")
        end,
        notifyScopeOpened = notifyScopeOpened,
        notifyScopeClosed = notifyScopeClosed,
        completeTour = completeTour,
    }
end