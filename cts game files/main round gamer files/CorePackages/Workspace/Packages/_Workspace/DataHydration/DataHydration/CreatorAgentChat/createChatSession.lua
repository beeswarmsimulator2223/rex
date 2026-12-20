-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.createChatSession
-- Decompile time: 75.48 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local AcpProtocol = require(script.Parent.Acp.AcpProtocol)
local classifyRequestFailure = require(script.Parent.classifyRequestFailure)
local chatOpenTelemetry = require(script.Parent.chatOpenTelemetry)
local experimentOverride = require(script.Parent.experimentOverride)
local getFundingError = require(script.Parent.getFundingError)
local sendConfiguration = require(script.Parent.sendConfiguration)
local FFlagBuildExperiencePromptQueue = require(script.Parent.FFlagBuildExperiencePromptQueue)
local FFlagDataHydrationAccountReset = SharedFlags.FFlagDataHydrationAccountReset
local FFlagBuildExperienceChatOpenId = SharedFlags.FFlagBuildExperienceChatOpenId
local FFlagBuildExperienceAdvancedPreviewSpecs = SharedFlags.FFlagBuildExperienceAdvancedPreviewSpecs
local sessionHistoryMerge = require(script.Parent.sessionHistoryMerge)

require(script.Parent.types)

local constants = require(script.Parent.ChatSession.constants)
local historyLoader = require(script.Parent.ChatSession.historyLoader)
local historyPageUtils = require(script.Parent.ChatSession.historyPageUtils)
local historyPolling = require(script.Parent.ChatSession.historyPolling)
local sendPrompt = require(script.Parent.ChatSession.sendPrompt)
local sessionHistoryCache = require(script.Parent.ChatSession.sessionHistoryCache)
local sessionScalarState = require(script.Parent.ChatSession.sessionScalarState)

require(script.Parent.ChatSession.sessionDeps)

local FFlagBuildExperiencePromptFailureTelemetry = SharedFlags.FFlagBuildExperiencePromptFailureTelemetry

return function(a1, a2, a3, a4)
    -- Line: 46
    -- upvalues: sessionScalarState (val), constants (val), sessionHistoryCache (val), experimentOverride (val)
    -- upvalues: chatOpenTelemetry (val), sessionHistoryMerge (val), Signals (val), historyPageUtils (val)
    -- upvalues: FFlagDataHydrationAccountReset (val), FFlagBuildExperiencePromptQueue (val), historyLoader (val)
    -- upvalues: historyPolling (val), AcpProtocol (val), FFlagBuildExperiencePromptFailureTelemetry (val)
    -- upvalues: classifyRequestFailure (val), FFlagBuildExperienceChatOpenId (val), getFundingError (val)
    -- upvalues: FFlagBuildExperienceAdvancedPreviewSpecs (val), sendConfiguration (val), sendPrompt (val)
    -- types: a2: number?, a3: number?, a4: string?
    local u4 = {}
    local u5 = {}
    local u9 = sessionScalarState.createSessionScalarState(a4)
    local u10 = 0
    local u11 = nil
    local rpcTimeoutSeconds = a1.rpcTimeoutSeconds

    if not rpcTimeoutSeconds then
        rpcTimeoutSeconds = constants.getRpcTimeoutSeconds()
    end

    local u18 = sessionHistoryCache.createSessionHistoryCache()
    local u19 = 0
    local u20 = 0
    local u21 = 0
    local u22 = nil
    local u23 = nil

    local function getExperimentKey() -- Line: 71; upvalues: experimentOverride (upval), u9 (val), u22 (ref)
        return experimentOverride.getKey(u9.getCasSessionId(false)) or u22
    end

    local function captureSessionNewExperiment()
        -- Line: 75
        -- upvalues: u23 (ref), experimentOverride (upval), u9 (val), u22 (ref)
        u23 = if not experimentOverride.isEnabled() then
            nil
        else
            experimentOverride.getExperiment(experimentOverride.getKey(u9.getCasSessionId(false)) or u22)
    end

    local function buildMergedHistory() -- Line: 87; upvalues: sessionHistoryMerge (upval), u4 (ref), u5 (ref)
        return sessionHistoryMerge.orderMergedHistoryItems(u4, u5)
    end

    local v1, u37 = Signals.createSignal(buildMergedHistory())

    local function snapshotActiveSession() -- Line: 110; upvalues: u9 (val), u4 (ref), u5 (ref)
        local v1 = u9.getCasSessionId(false)

        if v1 ~= nil and v1 ~= "" then
            return {
                loadedBySequenceId = u4,
                overlayBySequenceId = u5,
                hasLoadedHistory = u9.getHasLoadedHistory(false),
                nextHistoryPageToken = u9.getNextHistoryPageToken(false),
                latestObservedHistorySequenceId = u9.getLatestObservedHistorySequenceId(false),
            }
        end

        return nil
    end

    local function saveActiveSessionToCache() -- Line: 124; upvalues: u9 (val), snapshotActiveSession (val), u18 (val)
        local v1 = u9.getCasSessionId(false)

        if v1 ~= nil and v1 ~= "" and u9.getHasLoadedHistory(false) then
            local v2 = snapshotActiveSession()

            if v2 ~= nil then
                u18.save(v1, v2)
            end
        end
    end

    local function restoreSessionFromCache(a1)
        -- Line: 135
        -- upvalues: u18 (val), u4 (ref), u5 (ref), u9 (val), u37 (val), buildMergedHistory (val)
        -- types: a1: string
        local v1 = u18.restore(a1)

        if v1 == nil then
            return false
        end

        u4 = v1.loadedBySequenceId
        u5 = v1.overlayBySequenceId

        u9.setHasLoadedHistory(v1.hasLoadedHistory)
        u9.setNextHistoryPageToken(v1.nextHistoryPageToken)
        u9.setLatestObservedHistorySequenceId(v1.latestObservedHistorySequenceId)
        u37(buildMergedHistory())

        return true
    end

    local function clearActiveSessionState()
        -- Line: 149
        -- upvalues: u4 (ref), u5 (ref), u9 (val), u37 (val), buildMergedHistory (val)
        u4 = {}
        u5 = {}

        u9.setHasLoadedHistory(false)
        u9.setNextHistoryPageToken(nil)
        u9.setHistoryLoadInFlight(false)
        u9.setLatestObservedHistorySequenceId(nil)
        u37(buildMergedHistory())
    end

    local function setCasSessionIdInternal(a1_2)
        -- Line: 159
        -- upvalues: u9 (val), u19 (ref), FFlagDataHydrationAccountReset (upval)
        -- upvalues: FFlagBuildExperiencePromptQueue (upval), u10 (ref), snapshotActiveSession (val), u18 (val)
        -- upvalues: experimentOverride (upval), u22 (ref), u4 (ref), u5 (ref), u37 (val), buildMergedHistory (val)
        -- upvalues: a1 (val), clearActiveSessionState (val)
        -- types: a1_2: string
        local v1

        if a1_2 == "" or u9.getCasSessionId(false) == a1_2 then
            return
        end

        u19 = u19 + 1

        if FFlagDataHydrationAccountReset then
            u9.setModels(nil)
            u9.setHasObservedModels(false)
        end

        if FFlagBuildExperiencePromptQueue then
            u9.setQueueCapability(nil)

            u10 = 0
        end

        local v2 = u9.getCasSessionId(false)

        if v2 ~= nil and v2 ~= "" and u9.getHasLoadedHistory(false) then
            v1 = snapshotActiveSession()

            if v1 ~= nil then
                u18.save(v2, v1)
            end
        end

        u9.setCasSessionId(a1_2)

        if FFlagDataHydrationAccountReset and experimentOverride.isEnabled() then
            experimentOverride.move(u22, experimentOverride.getKey(a1_2))
        end

        u9.setHistoryLoadInFlight(false)

        v1 = u18.restore(a1_2)

        if v1 ~= nil then
            u4 = v1.loadedBySequenceId
            u5 = v1.overlayBySequenceId

            u9.setHasLoadedHistory(v1.hasLoadedHistory)
            u9.setNextHistoryPageToken(v1.nextHistoryPageToken)
            u9.setLatestObservedHistorySequenceId(v1.latestObservedHistorySequenceId)
            u37(buildMergedHistory())

            v2 = true
        else
            v2 = false
        end

        if v2 then
            a1.onCasSessionIdChanged(a1_2)
            return
        end

        clearActiveSessionState()
        a1.onCasSessionIdChanged(a1_2)
    end

    local function mergeHistoryPage(a1, a2)
        -- Line: 190
        -- upvalues: sessionHistoryMerge (upval), u4 (ref), u5 (ref), u9 (val), historyPageUtils (upval), u37 (val)
        -- upvalues: buildMergedHistory (val)
        -- types: a1: table, a2: string?
        sessionHistoryMerge.mergeHistoryIntoMap(u4, a1, u5)
        u9.setNextHistoryPageToken(a2)
        u9.noteHistorySequenceId(historyPageUtils.getMaxHistorySequenceId(a1))
        u37(buildMergedHistory())
    end

    local function awaitRequest(a1, a2, a3)
        -- Line: 204
        -- upvalues: historyPageUtils (upval), rpcTimeoutSeconds (val)
        -- types: a2: function?, a3: number?
        local v1 = historyPageUtils.awaitRequestState(a1.state, a3 or os.clock() + rpcTimeoutSeconds, a2)

        if a2 ~= nil then
            a1.dispose()
        end

        return v1
    end

    local function publishModels(a1) -- Line: 217; upvalues: u9 (val)
        local _roblox = if not a1 then
            nil
        else
            if not a1._meta then nil else a1._meta._roblox
        u9.setModels(if not _roblox then nil else _roblox.models)
        u9.setHasObservedModels(true)
    end

    local function publishQueueCapability(a1, a2) -- Line: 227; upvalues: u10 (ref), u9 (val); types: a2: boolean?
        local _roblox = if not a1 then
            nil
        else
            if not a1._meta then nil else a1._meta._roblox
        local queue = if not _roblox then nil else _roblox.queue

        if typeof(queue) == "table" and typeof(queue.v) == "number" then
            u10 = 0
            u9.setQueueCapability(queue)

            return
        end

        u10 = u10 + 1

        if a2 == true or u10 >= 2 then
            u9.setQueueCapability(nil)
        end
    end

    local function publishExperiment(a1, a2)
        -- Line: 244
        -- upvalues: experimentOverride (upval), FFlagDataHydrationAccountReset (upval)
        -- types: a1: string
        local experiment

        if not experimentOverride.isEnabled() then
            return
        end

        local v1 = experimentOverride.getKey(a1)

        if experimentOverride.isPending(v1) then
            return
        end

        if FFlagDataHydrationAccountReset and experimentOverride.hasInternalEdit(v1) then
            return
        end

        if (if a2 == nil then
            nil
        else
            if a2._meta == nil then
                nil
            else
                if a2._meta._roblox == nil then nil else a2._meta._roblox.experiment)
            == nil then
            experimentOverride.clear(v1)
            return
        end

        local v2 = if not FFlagDataHydrationAccountReset then nil else experiment
        experimentOverride.hydrate(v1, experiment.specVersion, v2)
    end

    local function loadSession(a1_2, a2, a3, a4)
        -- Line: 274
        -- upvalues: u19 (ref), u20 (ref), u9 (val), a1 (val), historyPageUtils (upval), rpcTimeoutSeconds (val)
        -- upvalues: FFlagBuildExperiencePromptQueue (upval), publishQueueCapability (val), u21 (ref)
        -- upvalues: publishExperiment (val)
        -- types: a1_2: string, a2: string?, a3: function, a4: number?
        local u4 = u19
        u20 = u20 + 1
        local v1 = u20

        local function isStale() -- Line: 283; upvalues: a3 (val), u4 (val), u19 (upval), u9 (upval), a1_2 (val)
            local v1 = a3()

            if not v1 then
                v1 = true

                if u4 == u19 then
                    v1 = (u9.getCasSessionId(false)) ~= a1_2
                end
            end

            return v1
        end

        local v2 = a3()

        if not v2 then
            v2 = true

            if u4 == u19 then
                v2 = u9.getCasSessionId(false) ~= a1_2
            end
        end

        if v2 then
            return {status = "pending"}
        end

        v2 = a1.sessionLoad(
            a1_2,
            {historyPageToken = a2}
        )
        local v3 = historyPageUtils.awaitRequestState(v2.state, a4 or os.clock() + rpcTimeoutSeconds, isStale)

        if isStale ~= nil then
            v2.dispose()
        end

        local v4 = a3()

        if not v4 then
            v4 = true

            if u4 == u19 then
                v4 = u9.getCasSessionId(false) ~= a1_2
            end
        end

        if v4 then
            return {status = "pending"}
        end

        if FFlagBuildExperiencePromptQueue and a2 == nil and v3.status == "succeeded" then
            publishQueueCapability(v3.result)
        end

        if v3.status == "succeeded" and u21 < v1 then
            u21 = v1
            local result = v3.result
            local _roblox = if not result then
                nil
            else
                if not result._meta then nil else result._meta._roblox

            u9.setModels(if not _roblox then nil else _roblox.models)
            u9.setHasObservedModels(true)
            publishExperiment(a1_2, v3.result)
        end

        return v3
    end

    local v2 = historyLoader.createHistoryLoader(
        {
            deps = a1,
            rpcTimeoutSeconds = rpcTimeoutSeconds,
            getCasSessionId = function() -- Line: 308; upvalues: u9 (val)
                return u9.getCasSessionId(false)
            end,
            getHistoryLoadInFlight = function() -- Line: 311; upvalues: u9 (val)
                return u9.getHistoryLoadInFlight(false)
            end,
            setHistoryLoadInFlight = u9.setHistoryLoadInFlight,
            getNextHistoryPageToken = function() -- Line: 315; upvalues: u9 (val)
                return u9.getNextHistoryPageToken(false)
            end,
            setNextHistoryPageToken = u9.setNextHistoryPageToken,
            getLoadedBySequenceId = function() -- Line: 319; upvalues: u4 (ref)
                return u4
            end,
            setLoadedBySequenceId = function(a1) -- Line: 322; upvalues: u4 (ref); types: a1: table
                u4 = a1
            end,
            getOverlayBySequenceId = function() -- Line: 325; upvalues: u5 (ref)
                return u5
            end,
            setOverlayBySequenceId = function(a1) -- Line: 328; upvalues: u5 (ref); types: a1: table
                u5 = a1
            end,
            buildMergedHistory = buildMergedHistory,
            mergeHistoryPage = mergeHistoryPage,
            noteHistorySequenceIds = function(a1) -- Line: 99; upvalues: u9 (val), historyPageUtils (upval); types: a1: table
                u9.noteHistorySequenceId(historyPageUtils.getMaxHistorySequenceId(a1))
            end,
            notifyMergedHistoryChanged = function() -- Line: 95; upvalues: u37 (val), buildMergedHistory (val)
                u37(buildMergedHistory())
            end,
            markHistoryLoaded = u9.markHistoryLoaded,
            getRefreshGeneration = function() -- Line: 336; upvalues: u19 (ref)
                return u19
            end,
            onInitialSessionLoad = function(a1, a2)
                -- Line: 339
                -- upvalues: publishExperiment (val), FFlagBuildExperiencePromptQueue (upval), u9 (val)
                -- upvalues: publishQueueCapability (val)
                -- types: a1: string
                publishExperiment(a1, a2)

                if FFlagBuildExperiencePromptQueue and u9.getCasSessionId(false) == a1 then
                    publishQueueCapability(a2)
                end
            end,
        },
        if not FFlagDataHydrationAccountReset then nil else loadSession
    )
    local u95 = historyPolling.createHistoryPolling(
        {
            deps = a1,
            rpcTimeoutSeconds = rpcTimeoutSeconds,
            getCasSessionId = function() -- Line: 355; upvalues: u9 (val)
                return u9.getCasSessionId(false)
            end,
            getNextHistoryPageToken = function() -- Line: 358; upvalues: u9 (val)
                return u9.getNextHistoryPageToken(false)
            end,
            mergeHistoryPage = mergeHistoryPage,
        },
        if not FFlagDataHydrationAccountReset then nil else loadSession
    )

    local function ensureInitialized(a1_2)
        -- Line: 364
        -- upvalues: u9 (val), a1 (val), AcpProtocol (upval), historyPageUtils (upval), rpcTimeoutSeconds (val)
        -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), classifyRequestFailure (upval)
        -- types: a1_2: function?
        if u9.getInitialized(false) then
            return true, nil, nil
        end

        local v1 = a1.initialize({protocolVersion = AcpProtocol.ProtocolVersion})
        local v2 = historyPageUtils.awaitRequestState(v1.state, os.clock() + rpcTimeoutSeconds, a1_2)

        if a1_2 ~= nil then
            v1.dispose()
        end

        if a1_2 ~= nil and a1_2() then
            return false, nil, nil
        end

        if v2.status == "succeeded" then
            u9.setInitialized(true)
            return true, nil, nil
        end

        local v3 = false
        local errorCode = v2.errorCode

        if FFlagBuildExperiencePromptFailureTelemetry then
            return v3, errorCode, (classifyRequestFailure(v2))
        end

        return v3, errorCode, nil
    end

    local function createCasSession(a1_2, a2_2, a3_2, a4, a5)
        -- Line: 382
        -- upvalues: u19 (ref), FFlagDataHydrationAccountReset (upval), u23 (ref), u9 (val), a2 (val), a3 (val)
        -- upvalues: ensureInitialized (val), FFlagBuildExperiencePromptFailureTelemetry (upval), a1 (val)
        -- upvalues: FFlagBuildExperienceChatOpenId (upval), historyPageUtils (upval), rpcTimeoutSeconds (val)
        -- upvalues: getFundingError (upval), classifyRequestFailure (upval), experimentOverride (upval), u22 (ref)
        -- upvalues: FFlagBuildExperienceAdvancedPreviewSpecs (upval), sendConfiguration (upval)
        -- upvalues: setCasSessionIdInternal (val), FFlagBuildExperiencePromptQueue (upval), u10 (ref)
        -- types: a2_2: function?, a4: function?, a5: string?
        local _roblox, _roblox_2, queue, result, sessionId, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
        local u5 = u19

        local function isStale() -- Line: 390; upvalues: u5 (val), u19 (upval), a2_2 (val)
            local v1 = true

            if u5 == u19 then
                v1 = false

                if a2_2 ~= nil then
                    v1 = a2_2()
                end
            end

            return v1
        end

        local experiment = if not FFlagDataHydrationAccountReset then
            u23
        else
            if a3_2 == nil then u23 else a3_2.experiment
        local v11 = u9.getCasSessionId(false)

        if v11 ~= nil and not FFlagDataHydrationAccountReset then
            return v11, nil
        end

        if v11 ~= nil then
            v10, v1, v2 = ensureInitialized(if not FFlagDataHydrationAccountReset then a2_2 else isStale)

            if FFlagDataHydrationAccountReset then
                v3 = true

                if u5 == u19 then
                    v3 = false

                    if a2_2 ~= nil then
                        v3 = a2_2()
                    end
                end

                if v3 then
                    return nil, nil
                end
            end

            if not v10 then
                return nil,
                    {
                        stage = "initialize",
                        errorCode = v1,
                        requestFailure = if not FFlagBuildExperiencePromptFailureTelemetry then nil else v2,
                    }
            end

            if v11 ~= nil then
                return v11, nil
            end

            if a4 ~= nil and a4() then
                return nil, nil
            end

            v3 = a1.sessionNew({
                application = "build",
                project = {universeId = a2, placeId = a3},
                experiment = if not FFlagDataHydrationAccountReset then u23 else experiment,
                model = if not FFlagDataHydrationAccountReset then nil else a1_2,
                chatOpenId = if not FFlagBuildExperienceChatOpenId then nil else a5,
            })
            v4 = historyPageUtils.awaitRequestState(v3.state, os.clock() + rpcTimeoutSeconds, if not FFlagDataHydrationAccountReset then a2_2 else isStale)

            if v5 ~= nil then
                v3.dispose()
            end

            if FFlagDataHydrationAccountReset then
                v5 = true

                if u5 == u19 then
                    v5 = false

                    if a2_2 ~= nil then
                        v5 = a2_2()
                    end
                end

                if v5 then
                    return nil, nil
                end
            end

            if v4.status ~= "succeeded" then
                v5 = nil
                v6 = nil

                if FFlagDataHydrationAccountReset then
                    v7, v8 = getFundingError(v4)
                    v5 = v7
                    v6 = v8
                end

                return nil,
                    {
                        stage = "session_new",
                        message = if not FFlagDataHydrationAccountReset then nil else v4.error,
                        errorCode = v4.errorCode,
                        fundingReason = v5,
                        fundingDetails = v6,
                        requestFailure = if not FFlagBuildExperiencePromptFailureTelemetry then
                            nil
                        else
                            classifyRequestFailure(v4),
                    }
            end

            result = v4.result
            sessionId = if typeof(result) ~= "table" then nil else result.sessionId

            if typeof(sessionId) == "string" and sessionId ~= "" then
                if experimentOverride.isEnabled() then
                    v7 = experimentOverride.getKey(sessionId)
                    v8 = if not FFlagDataHydrationAccountReset then u23 else experiment

                    if experimentOverride.has(u22) then
                        experimentOverride.move(u22, v7)
                    elseif v8 ~= nil then
                        v9 = if not FFlagBuildExperienceAdvancedPreviewSpecs then nil else v8
                        experimentOverride.hydrate(v7, v8.specVersion, v9)
                    end

                    if not FFlagDataHydrationAccountReset
                        or a3_2 == nil
                        or sendConfiguration.sameExperiment(experimentOverride.getPromptExperiment(v7), v8) then
                        experimentOverride.consumePending(v7)
                    end
                end

                setCasSessionIdInternal(sessionId)

                if FFlagDataHydrationAccountReset then
                    if u9.getCasSessionId(false) ~= sessionId then
                        return nil, nil
                    end

                    _roblox = if not result then
                        nil
                    else
                        if not result._meta then nil else result._meta._roblox
                    u9.setModels(if not _roblox then nil else _roblox.models)
                    u9.setHasObservedModels(true)
                end

                if FFlagBuildExperiencePromptQueue then
                    _roblox_2 = if not result then
                        nil
                    else
                        if not result._meta then nil else result._meta._roblox
                    queue = if not _roblox_2 then nil else _roblox_2.queue

                    if typeof(queue) ~= "table" or typeof(queue.v) ~= "number" then
                        u10 = u10 + 1
                        u9.setQueueCapability(nil)
                    else
                        u10 = 0
                        u9.setQueueCapability(queue)
                    end
                end

                return sessionId, nil
            end

            return nil, {stage = "session_new"}
        end

        if a2 ~= nil and a3 ~= nil then
            v10, v1, v2 = ensureInitialized(if not FFlagDataHydrationAccountReset then a2_2 else isStale)

            if FFlagDataHydrationAccountReset then
                v3 = true

                if u5 == u19 then
                    v3 = false

                    if a2_2 ~= nil then
                        v3 = a2_2()
                    end
                end

                if v3 then
                    return nil, nil
                end
            end

            if not v10 then
                return nil,
                    {
                        stage = "initialize",
                        errorCode = v1,
                        requestFailure = if not FFlagBuildExperiencePromptFailureTelemetry then nil else v2,
                    }
            end

            if v11 ~= nil then
                return v11, nil
            end

            if a4 ~= nil and a4() then
                return nil, nil
            end

            v3 = a1.sessionNew({
                application = "build",
                project = {universeId = a2, placeId = a3},
                experiment = if not FFlagDataHydrationAccountReset then u23 else experiment,
                model = if not FFlagDataHydrationAccountReset then nil else a1_2,
                chatOpenId = if not FFlagBuildExperienceChatOpenId then nil else a5,
            })
            v4 = historyPageUtils.awaitRequestState(v3.state, os.clock() + rpcTimeoutSeconds, if not FFlagDataHydrationAccountReset then a2_2 else isStale)

            if v5 ~= nil then
                v3.dispose()
            end

            if FFlagDataHydrationAccountReset then
                v5 = true

                if u5 == u19 then
                    v5 = false

                    if a2_2 ~= nil then
                        v5 = a2_2()
                    end
                end

                if v5 then
                    return nil, nil
                end
            end

            if v4.status ~= "succeeded" then
                v5 = nil
                v6 = nil

                if FFlagDataHydrationAccountReset then
                    v7, v8 = getFundingError(v4)
                    v5 = v7
                    v6 = v8
                end

                return nil,
                    {
                        stage = "session_new",
                        message = if not FFlagDataHydrationAccountReset then nil else v4.error,
                        errorCode = v4.errorCode,
                        fundingReason = v5,
                        fundingDetails = v6,
                        requestFailure = if not FFlagBuildExperiencePromptFailureTelemetry then
                            nil
                        else
                            classifyRequestFailure(v4),
                    }
            end

            result = v4.result
            sessionId = if typeof(result) ~= "table" then nil else result.sessionId

            if typeof(sessionId) == "string" and sessionId ~= "" then
                if experimentOverride.isEnabled() then
                    v7 = experimentOverride.getKey(sessionId)
                    v8 = if not FFlagDataHydrationAccountReset then u23 else experiment

                    if experimentOverride.has(u22) then
                        experimentOverride.move(u22, v7)
                    elseif v8 ~= nil then
                        v9 = if not FFlagBuildExperienceAdvancedPreviewSpecs then nil else v8
                        experimentOverride.hydrate(v7, v8.specVersion, v9)
                    end

                    if not FFlagDataHydrationAccountReset
                        or a3_2 == nil
                        or sendConfiguration.sameExperiment(experimentOverride.getPromptExperiment(v7), v8) then
                        experimentOverride.consumePending(v7)
                    end
                end

                setCasSessionIdInternal(sessionId)

                if FFlagDataHydrationAccountReset then
                    if u9.getCasSessionId(false) ~= sessionId then
                        return nil, nil
                    end

                    _roblox = if not result then
                        nil
                    else
                        if not result._meta then nil else result._meta._roblox
                    u9.setModels(if not _roblox then nil else _roblox.models)
                    u9.setHasObservedModels(true)
                end

                if FFlagBuildExperiencePromptQueue then
                    _roblox_2 = if not result then
                        nil
                    else
                        if not result._meta then nil else result._meta._roblox
                    queue = if not _roblox_2 then nil else _roblox_2.queue

                    if typeof(queue) ~= "table" or typeof(queue.v) ~= "number" then
                        u10 = u10 + 1
                        u9.setQueueCapability(nil)
                    else
                        u10 = 0
                        u9.setQueueCapability(queue)
                    end
                end

                return sessionId, nil
            end

            return nil, {stage = "session_new"}
        end

        return nil, {stage = "missing_project"}
    end

    local u116 = nil

    local function newSetup(a1, a2, a3)
        -- Line: 514
        -- upvalues: u19 (ref), u23 (ref), FFlagBuildExperienceChatOpenId (upval)
        -- types: a3: string?
        return {
            persistent = false,
            committed = false,
            done = false,
            generation = u19,
            model = a1,
            experiment = if a2 == nil then u23 else a2.experiment,
            abandoners = {},
            chatOpenId = if not FFlagBuildExperienceChatOpenId then nil else a3,
        }
    end

    local function canAbandon(a1) -- Line: 531; types: a1: table
        if a1.persistent then
            return false
        end

        for i in a1.abandoners do
            if not i() then
                return false
            end
        end

        return true
    end

    local function isReplaceable(a1) -- Line: 545; types: a1: table
        local v1 = not a1.committed

        if v1 then
            v1 = not a1.done

            if v1 then
                if a1.persistent then
                    return false
                end

                for i in a1.abandoners do
                    if not i() then
                        return false
                    end
                end

                v1 = true
            end
        end

        return v1
    end

    local function ensureCasSession(a1, a2, a3, a4, a5)
        -- Line: 549
        -- upvalues: FFlagDataHydrationAccountReset (upval), u9 (val), createCasSession (val)
        -- upvalues: FFlagBuildExperienceChatOpenId (upval), u116 (ref), u19 (ref), newSetup (val)
        -- upvalues: sendConfiguration (upval)
        -- types: a2: function?, a4: boolean?, a5: string?
        local v1

        if not FFlagDataHydrationAccountReset then
            return createCasSession(a1, a2, a3, nil, if not FFlagBuildExperienceChatOpenId then nil else a5)
        end

        if u9.getCasSessionId(false) ~= nil and u9.getInitialized(false) then
            return createCasSession(a1, a2, a3, nil, if not FFlagBuildExperienceChatOpenId then nil else a5)
        end

        local function callerCancelled() -- Line: 568; upvalues: a2 (val)
            local v1 = false

            if a2 ~= nil then
                v1 = a2()
            end

            return v1
        end

        local v2 = false

        if a2 ~= nil then
            v2 = a2()
        end

        if v2 then
            return nil, nil
        end

        v2 = u116
        local v3 = true

        if v2 ~= nil then
            v3 = v2.generation ~= u19
        end

        if v3 then
            u116 = (newSetup(a1, a3, a5))
        end

        local u210 = v2
        local v4 = false

        if u9.getCasSessionId(false) == nil then
            v4 = false

            if u210.model ~= nil then
                v4 = false

                if a1 ~= nil then
                    v4 = a1 ~= u210.model
                end
            end
        end

        local v5 = false

        if u9.getCasSessionId(false) == nil then
            v5 = false

            if a3 ~= nil then
                v5 = true

                if u210.model == a3.tier then
                    v5 = not sendConfiguration.sameExperiment(u210.experiment, a3.experiment)
                end
            end
        end

        if not v3 then
            if not v4 and not v5 then
                if v4 then
                    return nil,
                        {
                            stage = "session_new",
                            message = "session creation already started with a different model",
                        }
                end

                if v5 then
                    return nil,
                        {
                            stage = "session_new",
                            message = "session creation already started with a different send configuration",
                        }
                end

                if not a4 or a2 == nil then
                    u210.persistent = true
                else
                    u210.abandoners[callerCancelled] = true
                end

                if v3 then
                    task.spawn(function()
                        -- Line: 611
                        -- upvalues: createCasSession (upval), a1 (val), a3 (val), u210 (ref), u116 (upval)
                        local v1 = createCasSession
                        local chatOpenId = u210.chatOpenId
                        local success, err, v2 = pcall(
                            v1,
                            a1,
                            nil,
                            a3,
                            function() -- Line: 612; upvalues: u210 (upval)
                                local v1
                                local v2 = u210

                                if not v2.persistent then
                                    for i in v2.abandoners do
                                        if not i() then
                                            if false then
                                                return true
                                            end

                                            u210.committed = true

                                            return false
                                        end
                                    end

                                    v1 = true
                                else
                                    v1 = false
                                end

                                if v1 then
                                    return true
                                end

                                u210.committed = true

                                return false
                            end,
                            chatOpenId
                        )
                        u210.sessionId = if not success then nil else err
                        u210.error = if not success then
                            {stage = "session_new", message = tostring(err)}
                        else
                            v2
                        u210.done = true

                        if u116 == u210 then
                            u116 = nil
                        end
                    end)
                end

                while not u210.done do
                    v1 = false

                    if a2 ~= nil then
                        v1 = a2()
                    end

                    if v1 then
                        break
                    end

                    task.wait()
                end

                v1 = false

                if a2 ~= nil then
                    v1 = a2()
                end

                if v1 then
                    return nil, nil
                end

                if u210.sessionId ~= nil and u210.sessionId ~= u9.getCasSessionId(false) then
                    return nil, nil
                end

                return u210.sessionId, u210.error
            end

            local v6 = u210
            v1 = not v6.committed

            if v1 then
                v1 = not v6.done

                if v1 then
                    if not v6.persistent then
                        for i in v6.abandoners do
                            if not i() then
                                v1 = false

                                if v1 then
                                    u210 = newSetup(a1, a3, a5)
                                    u116 = u210

                                    if not a4 or a2 == nil then
                                        u210.persistent = true
                                    else
                                        u210.abandoners[callerCancelled] = true
                                    end

                                    if true then
                                        task.spawn(function()
                                            -- Line: 611
                                            -- upvalues: createCasSession (upval), a1 (val), a3 (val), u210 (ref)
                                            -- upvalues: u116 (upval)
                                            local v1 = createCasSession
                                            local chatOpenId = u210.chatOpenId
                                            local success, err, v2 = pcall(
                                                v1,
                                                a1,
                                                nil,
                                                a3,
                                                function() -- Line: 612; upvalues: u210 (upval)
                                                    local v1
                                                    local v2 = u210

                                                    if not v2.persistent then
                                                        for i in v2.abandoners do
                                                            if not i() then
                                                                if false then
                                                                    return true
                                                                end

                                                                u210.committed = true

                                                                return false
                                                            end
                                                        end

                                                        v1 = true
                                                    else
                                                        v1 = false
                                                    end

                                                    if v1 then
                                                        return true
                                                    end

                                                    u210.committed = true

                                                    return false
                                                end,
                                                chatOpenId
                                            )
                                            u210.sessionId = if not success then nil else err
                                            u210.error = if not success then
                                                {stage = "session_new", message = tostring(err)}
                                            else
                                                v2
                                            u210.done = true

                                            if u116 == u210 then
                                                u116 = nil
                                            end
                                        end)
                                    end

                                    while not u210.done do
                                        v1 = false

                                        if a2 ~= nil then
                                            v1 = a2()
                                        end

                                        if v1 then
                                            break
                                        end

                                        task.wait()
                                    end

                                    v1 = false

                                    if a2 ~= nil then
                                        v1 = a2()
                                    end

                                    if v1 then
                                        return nil, nil
                                    end

                                    if u210.sessionId ~= nil
                                        and u210.sessionId ~= u9.getCasSessionId(false) then
                                        return nil, nil
                                    end

                                    return u210.sessionId, u210.error
                                end

                                if v4 then
                                    return nil,
                                        {
                                            stage = "session_new",
                                            message = "session creation already started with a different model",
                                        }
                                end

                                if v5 then
                                    return nil,
                                        {
                                            stage = "session_new",
                                            message = "session creation already started with a different send configuration",
                                        }
                                end

                                if not a4 or a2 == nil then
                                    u210.persistent = true
                                else
                                    u210.abandoners[callerCancelled] = true
                                end

                                if v3 then
                                    task.spawn(function()
                                        -- Line: 611
                                        -- upvalues: createCasSession (upval), a1 (val), a3 (val), u210 (ref)
                                        -- upvalues: u116 (upval)
                                        local v1 = createCasSession
                                        local chatOpenId = u210.chatOpenId
                                        local success, err, v2 = pcall(
                                            v1,
                                            a1,
                                            nil,
                                            a3,
                                            function() -- Line: 612; upvalues: u210 (upval)
                                                local v1
                                                local v2 = u210

                                                if not v2.persistent then
                                                    for i in v2.abandoners do
                                                        if not i() then
                                                            if false then
                                                                return true
                                                            end

                                                            u210.committed = true

                                                            return false
                                                        end
                                                    end

                                                    v1 = true
                                                else
                                                    v1 = false
                                                end

                                                if v1 then
                                                    return true
                                                end

                                                u210.committed = true

                                                return false
                                            end,
                                            chatOpenId
                                        )
                                        u210.sessionId = if not success then nil else err
                                        u210.error = if not success then
                                            {stage = "session_new", message = tostring(err)}
                                        else
                                            v2
                                        u210.done = true

                                        if u116 == u210 then
                                            u116 = nil
                                        end
                                    end)
                                end

                                while not u210.done do
                                    v1 = false

                                    if a2 ~= nil then
                                        v1 = a2()
                                    end

                                    if v1 then
                                        break
                                    end

                                    task.wait()
                                end

                                v1 = false

                                if a2 ~= nil then
                                    v1 = a2()
                                end

                                if v1 then
                                    return nil, nil
                                end

                                if u210.sessionId ~= nil
                                    and u210.sessionId ~= u9.getCasSessionId(false) then
                                    return nil, nil
                                end

                                return u210.sessionId, u210.error
                            end
                        end

                        v1 = true
                    else
                        v1 = false
                    end
                end
            end

            if v1 then
                u210 = newSetup(a1, a3, a5)
                u116 = u210

                if not a4 or a2 == nil then
                    u210.persistent = true
                else
                    u210.abandoners[callerCancelled] = true
                end

                if true then
                    task.spawn(function()
                        -- Line: 611
                        -- upvalues: createCasSession (upval), a1 (val), a3 (val), u210 (ref), u116 (upval)
                        local v1 = createCasSession
                        local chatOpenId = u210.chatOpenId
                        local success, err, v2 = pcall(
                            v1,
                            a1,
                            nil,
                            a3,
                            function() -- Line: 612; upvalues: u210 (upval)
                                local v1
                                local v2 = u210

                                if not v2.persistent then
                                    for i in v2.abandoners do
                                        if not i() then
                                            if false then
                                                return true
                                            end

                                            u210.committed = true

                                            return false
                                        end
                                    end

                                    v1 = true
                                else
                                    v1 = false
                                end

                                if v1 then
                                    return true
                                end

                                u210.committed = true

                                return false
                            end,
                            chatOpenId
                        )
                        u210.sessionId = if not success then nil else err
                        u210.error = if not success then
                            {stage = "session_new", message = tostring(err)}
                        else
                            v2
                        u210.done = true

                        if u116 == u210 then
                            u116 = nil
                        end
                    end)
                end

                while not u210.done do
                    v1 = false

                    if a2 ~= nil then
                        v1 = a2()
                    end

                    if v1 then
                        break
                    end

                    task.wait()
                end

                v1 = false

                if a2 ~= nil then
                    v1 = a2()
                end

                if v1 then
                    return nil, nil
                end

                if u210.sessionId ~= nil and u210.sessionId ~= u9.getCasSessionId(false) then
                    return nil, nil
                end

                return u210.sessionId, u210.error
            end
        end

        if v4 then
            return nil, {stage = "session_new", message = "session creation already started with a different model"}
        end

        if v5 then
            return nil,
                {
                    stage = "session_new",
                    message = "session creation already started with a different send configuration",
                }
        end

        if not a4 or a2 == nil then
            u210.persistent = true
        else
            u210.abandoners[callerCancelled] = true
        end

        if v3 then
            task.spawn(function()
                -- Line: 611
                -- upvalues: createCasSession (upval), a1 (val), a3 (val), u210 (ref), u116 (upval)
                local v1 = createCasSession
                local chatOpenId = u210.chatOpenId
                local success, err, v2 = pcall(
                    v1,
                    a1,
                    nil,
                    a3,
                    function() -- Line: 612; upvalues: u210 (upval)
                        local v1
                        local v2 = u210

                        if not v2.persistent then
                            for i in v2.abandoners do
                                if not i() then
                                    if false then
                                        return true
                                    end

                                    u210.committed = true

                                    return false
                                end
                            end

                            v1 = true
                        else
                            v1 = false
                        end

                        if v1 then
                            return true
                        end

                        u210.committed = true

                        return false
                    end,
                    chatOpenId
                )
                u210.sessionId = if not success then nil else err
                u210.error = if not success then {stage = "session_new", message = tostring(err)} else v2
                u210.done = true

                if u116 == u210 then
                    u116 = nil
                end
            end)
        end

        while not u210.done do
            v1 = false

            if a2 ~= nil then
                v1 = a2()
            end

            if v1 then
                break
            end

            task.wait()
        end

        v1 = false

        if a2 ~= nil then
            v1 = a2()
        end

        if v1 then
            return nil, nil
        end

        if u210.sessionId ~= nil and u210.sessionId ~= u9.getCasSessionId(false) then
            return nil, nil
        end

        return u210.sessionId, u210.error
    end

    local u139 = sendPrompt.createSendPrompt({
        ensureInitialized = ensureInitialized,
        ensureCasSession = ensureCasSession,
        getSendChatOpenId = function() -- Line: 83; upvalues: chatOpenTelemetry (upval), a2 (val)
            return chatOpenTelemetry.getChatOpenIdForUniverse(a2)
        end,
        getLatestObservedHistorySequenceId = function() -- Line: 720; upvalues: u9 (val)
            return u9.getLatestObservedHistorySequenceId(false)
        end,
        noteTurnSequenceIds = function(a1) -- Line: 103; upvalues: u9 (val)
            local getLatestProcessedSequenceNumber = a1.getLatestProcessedSequenceNumber

            if getLatestProcessedSequenceNumber ~= nil then
                u9.noteHistorySequenceId(getLatestProcessedSequenceNumber())
            end
        end,
        startPollingTurnFromHistory = u95.startPollingTurnFromHistory,
        getAssistantTurnSequence = function() -- Line: 725; upvalues: u9 (val)
            return u9.getAssistantTurnSequence(false)
        end,
        incrementAssistantTurnSequence = u9.incrementAssistantTurnSequence,
        sessionPrompt = function(a1_2, a2)
            -- Line: 731
            -- upvalues: FFlagDataHydrationAccountReset (upval), experimentOverride (upval), u9 (val), u22 (ref)
            -- upvalues: a1 (val), sendConfiguration (upval)
            local experiment = if not FFlagDataHydrationAccountReset then
                if not experimentOverride.isEnabled() then
                    nil
                else
                    experimentOverride.getPromptExperiment(experimentOverride.getKey(u9.getCasSessionId(false)) or u22)
            else
                if a2 ~= nil then
                    a2.experiment
                else
                    if not experimentOverride.isEnabled() then
                        nil
                    else
                        experimentOverride.getPromptExperiment(experimentOverride.getKey(u9.getCasSessionId(false)) or u22)
            local u39 = a1.sessionPrompt({
                sessionId = a1_2.sessionId,
                prompt = a1_2.prompt,
                model = if not FFlagDataHydrationAccountReset then nil else a1_2.model,
                _meta = a1_2._meta,
                experiment = experiment,
            })

            if not FFlagDataHydrationAccountReset then
                if experiment ~= nil then
                    experimentOverride.consumePending(experimentOverride.getKey(u9.getCasSessionId(false)) or u22)
                end

                return u39, nil
            end

            local u44 = experimentOverride.getKey(a1_2.sessionId)
            local v1 = u39

            if experiment ~= nil then
                return v1,
                    function()
                        -- Line: 752
                        -- upvalues: u39 (val), sendConfiguration (upval), experimentOverride (upval), u44 (val)
                        -- upvalues: experiment (val)
                        if u39.isCurrentOwner == nil then
                            if sendConfiguration.sameExperiment(experimentOverride.getPromptExperiment(u44), experiment) then
                                experimentOverride.consumePending(u44)
                            end
                        elseif u39.isCurrentOwner()
                            and sendConfiguration.sameExperiment(experimentOverride.getPromptExperiment(u44), experiment) then
                            experimentOverride.consumePending(u44)
                        end
                    end
            end

            return v1, nil
        end,
        setActiveStop = function(a1) -- Line: 770; upvalues: u11 (ref); types: a1: function?
            u11 = a1
        end,
    })

    return {
        getModels = u9.getModels,
        hasObservedModels = u9.hasObservedModels,
        getQueueCapability = u9.getQueueCapability,
        prepareSession = if not FFlagDataHydrationAccountReset then
            nil
        else
            function(a1)
                -- Line: 638
                -- upvalues: FFlagBuildExperienceChatOpenId (upval), chatOpenTelemetry (upval), a2 (val)
                -- upvalues: sendConfiguration (upval), u19 (ref), u23 (ref), experimentOverride (upval), u9 (val)
                -- upvalues: u22 (ref), u116 (ref), ensureCasSession (val), loadSession (val)
                -- upvalues: FFlagDataHydrationAccountReset (upval), getFundingError (upval)
                -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), classifyRequestFailure (upval)
                -- upvalues: historyPageUtils (upval)
                local v1, v2
                local v3 = if not FFlagBuildExperienceChatOpenId then
                    nil
                else
                    chatOpenTelemetry.getChatOpenIdForUniverse(a2)
                local v4 = if a1 == nil then
                    nil
                else
                    if a1.sendConfiguration == nil then
                        nil
                    else
                        sendConfiguration.capture(a1.sendConfiguration.tier, a1.sendConfiguration.experiment)
                local tier = if v4 == nil then if a1 == nil then nil else a1.model else v4.tier
                local v5 = true

                if v4 ~= nil then
                    v5 = true

                    if a1 ~= nil then
                        v5 = true

                        if a1.model ~= nil then
                            v5 = a1.model == tier
                        end
                    end
                end

                assert(v5, "conflicting model tiers")

                local u37 = u19

                local function isCancelled() -- Line: 652; upvalues: u37 (val), u19 (upval), a1 (val)
                    local v1 = true

                    if u37 == u19 then
                        v1 = false

                        if a1 ~= nil then
                            v1 = false

                            if a1.isCancelled ~= nil then
                                v1 = a1.isCancelled()
                            end
                        end
                    end

                    return v1
                end

                local v6 = true

                if u37 == u19 then
                    v6 = false

                    if a1 ~= nil then
                        v6 = false

                        if a1.isCancelled ~= nil then
                            v6 = a1.isCancelled()
                        end
                    end
                end

                if v6 then
                    return nil, nil
                end

                if v4 == nil then
                    u23 = if not experimentOverride.isEnabled() then
                        nil
                    else
                        experimentOverride.getExperiment(experimentOverride.getKey(u9.getCasSessionId(false)) or u22)
                end

                v6 = u9.getCasSessionId(false)

                if v6 == nil then
                    if u116 ~= nil
                        and u116.generation == u37
                        and tier ~= nil
                        and tier ~= u116.model then
                        v2 = u116
                        v1 = not v2.committed

                        if v1 then
                            v1 = not v2.done

                            if v1 then
                                if not v2.persistent then
                                    for i in v2.abandoners do
                                        if not i() then
                                            if true then
                                                return nil,
                                                    {stage = "session_new", message = "session creation already started with a different model"}
                                            end

                                            return ensureCasSession(tier, if a1 == nil then nil else a1.isCancelled, v4, v4 ~= nil, v3)
                                        end
                                    end

                                    v1 = true
                                else
                                    v1 = false
                                end
                            end
                        end

                        if not v1 then
                            return nil,
                                {
                                    stage = "session_new",
                                    message = "session creation already started with a different model",
                                }
                        end
                    end

                    return ensureCasSession(tier, if a1 == nil then nil else a1.isCancelled, v4, v4 ~= nil, v3)
                end

                v1, v2 = ensureCasSession(nil, isCancelled, v4, nil, v3)
                local v7 = true

                if u37 == u19 then
                    v7 = false

                    if a1 ~= nil then
                        v7 = false

                        if a1.isCancelled ~= nil then
                            v7 = a1.isCancelled()
                        end
                    end
                end

                if v7 then
                    return nil, nil
                end

                if v1 == nil then
                    return nil, v2
                end

                v7 = loadSession(v6, nil, isCancelled)
                local v8 = true

                if u37 == u19 then
                    v8 = false

                    if a1 ~= nil then
                        v8 = false

                        if a1.isCancelled ~= nil then
                            v8 = a1.isCancelled()
                        end
                    end
                end

                if v8 then
                    return nil, nil
                end

                if v7.status == "succeeded" then
                    v8 = historyPageUtils.getSessionLoadHistory(v7.result)
                    u9.noteHistorySequenceId(historyPageUtils.getMaxHistorySequenceId(v8))

                    return v6, nil
                end

                v8 = nil
                local v9 = nil

                if FFlagDataHydrationAccountReset then
                    local v10, v11 = getFundingError(v7)
                    v8 = v10
                    v9 = v11
                end

                return nil,
                    {
                        stage = "session_load",
                        message = v7.error,
                        errorCode = v7.errorCode,
                        fundingReason = v8,
                        fundingDetails = v9,
                        requestFailure = if not FFlagBuildExperiencePromptFailureTelemetry then
                            nil
                        else
                            classifyRequestFailure(v7),
                    }
            end,
        universeId = a2,
        placeId = a3,
        getCasSessionId = function() -- Line: 815; upvalues: u9 (val)
            return u9.getCasSessionId(false)
        end,
        setCasSessionId = setCasSessionIdInternal,
        setPendingExperimentKey = function(a1)
            -- Line: 819
            -- upvalues: u22 (ref), FFlagDataHydrationAccountReset (upval), experimentOverride (upval), u9 (val)
            -- types: a1: string?
            u22 = a1

            if FFlagDataHydrationAccountReset and experimentOverride.isEnabled() then
                experimentOverride.move(a1, experimentOverride.getKey(u9.getCasSessionId(false)))
            end
        end,
        hasLoadedHistory = function() -- Line: 825; upvalues: u9 (val)
            return u9.getHasLoadedHistory(false)
        end,
        markHistoryLoaded = u9.markHistoryLoaded,
        getNextHistoryPageToken = function() -- Line: 829; upvalues: u9 (val)
            return u9.getNextHistoryPageToken(false)
        end,
        getMergedHistory = v1,
        ingestRealtimeUpdate = function(a1, a2)
            -- Line: 197
            -- upvalues: sessionHistoryMerge (upval), u5 (ref), u4 (ref), u9 (val), u37 (val), buildMergedHistory (val)
            -- types: a2: number
            if sessionHistoryMerge.ingestOverlayUpdate(u5, u4, a1, a2) then
                u9.noteHistorySequenceId(a2)
                u37(buildMergedHistory())
            end
        end,
        mergeHistoryPage = mergeHistoryPage,
        refreshSession = v2.refreshSession,
        loadOlderHistory = v2.loadOlderHistory,
        requestOlderHistoryWhile = v2.requestOlderHistoryWhile,
        sendPrompt = function(a1)
            -- Line: 838
            -- upvalues: FFlagDataHydrationAccountReset (upval), u23 (ref), experimentOverride (upval), u9 (val)
            -- upvalues: u22 (ref), u139 (val)
            if not FFlagDataHydrationAccountReset or a1.sendConfiguration == nil then
                u23 = if not experimentOverride.isEnabled() then
                    nil
                else
                    experimentOverride.getExperiment(experimentOverride.getKey(u9.getCasSessionId(false)) or u22)
            end

            return u139.sendPrompt(a1)
        end,
        stopActiveTurn = function() -- Line: 802; upvalues: u11 (ref)
            if u11 ~= nil then
                u11()
            end
        end,
        submitActiveToolResult = function(a1_2, a2, a3, a4)
            -- Line: 783
            -- upvalues: u9 (val), a1 (val)
            -- types: a1_2: table, a2: boolean?, a3: number?, a4: string?
            local v1 = u9.getCasSessionId(false)

            if v1 == nil then
                return nil
            end

            return a1.submitToolResult({
                sessionId = v1,
                turnId = a3,
                referenceId = a4,
                content = a1_2,
                isError = if a2 == nil then false else a2,
            })
        end,
        getActiveTurnHandle = function() -- Line: 775; upvalues: u9 (val), a1 (val)
            local v1 = u9.getCasSessionId(false)

            if v1 == nil then
                return nil
            end

            return a1.getActiveTurnHandle(v1)
        end,
        startPollingActiveTurn = function(a1) -- Line: 847; upvalues: u9 (val), u95 (val)
            local v1 = u9.getCasSessionId(false)

            if v1 == nil then
                return function() -- Line: 850
                end
            end

            return u95.startPollingActiveTurn(v1, a1)
        end,
    }
end