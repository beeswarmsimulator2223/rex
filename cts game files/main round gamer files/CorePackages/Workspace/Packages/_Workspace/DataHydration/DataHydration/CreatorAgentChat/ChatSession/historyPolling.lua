-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.ChatSession.historyPolling
-- Decompile time: 39.89 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local SharedFlags = require(Parent.SharedFlags)

require(script.Parent.Parent.types)

local constants = require(script.Parent.constants)
local historyPageUtils = require(script.Parent.historyPageUtils)

require(script.Parent.sessionDeps)

local FFlagBuildExperienceHistoryPollTelemetry = SharedFlags.FFlagBuildExperienceHistoryPollTelemetry

return {
    createHistoryPolling = function(a1, a2)
        -- Line: 32
        -- upvalues: historyPageUtils (val), constants (val), FFlagBuildExperienceHistoryPollTelemetry (val)
        -- types: a1: table
        local function pollSessionHistory(a1_2, a2_2, a3, a4, a5, a6)
            -- Line: 33
            -- upvalues: a2 (val), a1 (val), historyPageUtils (upval)
            -- types: a1_2: string, a2_2: number?, a3: function?, a4: function, a6: number?
            local v1, v2, v3, v4

            if a4() then
                return false
            end

            if a2 ~= nil then
                v1 = a2(a1_2, nil, a4)

                if not a4() and v1.status == "succeeded" then
                    v2 = historyPageUtils.getSessionLoadHistory(v1.result)

                    if #v2 ~= 0 and not a4() then
                        if a4() then
                            return false
                        end

                        a1.mergeHistoryPage(v2, a1.getNextHistoryPageToken())

                        v3 = a1.deps.ingestSessionHistory(a1_2, v2, a2_2)

                        if a3 ~= nil then
                            v4 = if a5 == nil then
                                nil
                            else
                                {
                                    pollTrigger = a5,
                                    appliedFromThisPoll = #v3,
                                    priorSequenceId = a6,
                                }

                            for k, n in v3 do
                                a3(n, v4)
                            end
                        end

                        if a4() then
                            return false
                        end

                        return #v3 > 0
                    end

                    return false
                end

                return false
            end

            v2 = a1.deps.sessionLoad(a1_2, nil)
            v1 = historyPageUtils.awaitRequestState(v2.state, os.clock() + a1.rpcTimeoutSeconds)

            if v1.status == "pending" then
                v2.dispose()
                return false
            end

            if not a4() and v1.status == "succeeded" then
                v2 = historyPageUtils.getSessionLoadHistory(v1.result)

                if #v2 ~= 0 and not a4() then
                    if a4() then
                        return false
                    end

                    a1.mergeHistoryPage(v2, a1.getNextHistoryPageToken())

                    v3 = a1.deps.ingestSessionHistory(a1_2, v2, a2_2)

                    if a3 ~= nil then
                        v4 = if a5 == nil then
                            nil
                        else
                            {pollTrigger = a5, appliedFromThisPoll = #v3, priorSequenceId = a6}

                        for i, j in v3 do
                            a3(j, v4)
                        end
                    end

                    if a4() then
                        return false
                    end

                    return #v3 > 0
                end

                return false
            end

            return false
        end

        local function startPollingTurnFromHistory(a1_2, a2, a3)
            -- Line: 89
            -- upvalues: historyPageUtils (upval), constants (upval), a1 (val)
            -- upvalues: FFlagBuildExperienceHistoryPollTelemetry (upval), pollSessionHistory (val)
            -- types: a1_2: string
            local u79
            local u4 = a3

            if not u4 then
                u4 = {}
            end

            local u12 = historyPageUtils.resolveNonNegativeNumber(u4.rtnIdleFallbackSeconds, constants.getRtnIdleFallbackSeconds())
            local u19 = historyPageUtils.resolveNonNegativeNumber(u4.rtnSequenceGapFallbackSeconds, constants.getRtnSequenceGapFallbackSeconds())
            local u26 = historyPageUtils.resolvePositiveNumber(u4.pollMinIntervalSeconds, constants.getPollMinIntervalSeconds())
            local u34 = historyPageUtils.resolvePositiveNumber(u4.pollMaxIntervalSeconds, constants.getPollMaxIntervalSeconds())

            if u34 < u26 then
                u34 = u26
            end

            local afterSequenceId = u4.afterSequenceId

            if afterSequenceId ~= nil and a2.setHistoryBoundary ~= nil then
                a2.setHistoryBoundary(afterSequenceId)
            end

            local noteProcessedSequenceNumber = a2.noteProcessedSequenceNumber

            if afterSequenceId ~= nil and noteProcessedSequenceNumber ~= nil then
                noteProcessedSequenceNumber(afterSequenceId)
            end

            local u49 = false
            local u50 = false
            local u51 = false
            local u52 = false
            local u53 = false
            local u57 = u26
            local u59 = os.clock()
            local u60 = false
            local u61 = 0
            local u62 = 0
            local u125 = 0

            local function shouldStopPolling() -- Line: 136; upvalues: u49 (ref), a2 (val), a1 (upval), a1_2 (val)
                local isDone = u49

                if not isDone then
                    isDone = a2.state(false).isDone

                    if not isDone then
                        isDone = true

                        if a1.getCasSessionId() == a1_2 then
                            isDone = false

                            if a2.isCurrentOwner ~= nil then
                                isDone = not a2.isCurrentOwner()
                            end
                        end
                    end
                end

                return isDone
            end

            local u70 = nil

            local function stopPolling() -- Line: 145; upvalues: u50 (ref), u57 (ref), u26 (val), u125 (ref)
                if not u50 then
                    return
                end

                u50 = false
                u57 = u26
                u125 = u125 + 1
            end

            local function startPolling()
                -- Line: 154
                -- upvalues: u50 (ref), u49 (ref), a2 (val), a1 (upval), a1_2 (val), u57 (ref), u26 (val), u70 (ref)
                if not u50 then
                    local isDone = u49

                    if not isDone then
                        isDone = a2.state(false).isDone

                        if not isDone then
                            isDone = true

                            if a1.getCasSessionId() == a1_2 then
                                isDone = false

                                if a2.isCurrentOwner ~= nil then
                                    isDone = not a2.isCurrentOwner()
                                end
                            end
                        end
                    end

                    if not isDone then
                        u50 = true
                        u57 = u26

                        u70(0)
                    end
                end
            end

            local function updatePollingState()
                -- Line: 163
                -- upvalues: u49 (ref), a2 (val), a1 (upval), a1_2 (val), u50 (ref), u57 (ref), u26 (val), u125 (ref)
                -- upvalues: u51 (ref), u53 (ref), u70 (ref)
                local isDone = u49

                if not isDone then
                    isDone = a2.state(false).isDone

                    if not isDone then
                        isDone = true

                        if a1.getCasSessionId() == a1_2 then
                            isDone = false

                            if a2.isCurrentOwner ~= nil then
                                isDone = not a2.isCurrentOwner()
                            end
                        end
                    end
                end

                if isDone then
                    if not u50 then
                        return
                    end

                    u50 = false
                    u57 = u26
                    u125 = u125 + 1

                    return
                end

                if not u51 and not u53 then
                    if not u50 then
                        return
                    end

                    u50 = false
                    u57 = u26
                    u125 = u125 + 1

                    return
                end

                if u50 then
                    return
                end

                local isDone_2 = u49

                if not isDone_2 then
                    isDone_2 = a2.state(false).isDone

                    if not isDone_2 then
                        isDone_2 = true

                        if a1.getCasSessionId() == a1_2 then
                            isDone_2 = false

                            if a2.isCurrentOwner ~= nil then
                                isDone_2 = not a2.isCurrentOwner()
                            end
                        end
                    end
                end

                if isDone_2 then
                    return
                end

                u50 = true
                u57 = u26

                u70(0)
            end

            local function refreshSequenceGapState()
                -- Line: 173
                -- upvalues: a2 (val), u52 (ref), u53 (ref), u62 (ref), u19 (val), u49 (ref), a1 (upval), a1_2 (val)
                -- upvalues: u50 (ref), u57 (ref), u26 (val), u125 (ref), u51 (ref), u70 (ref)
                local hasSequenceGap = a2.hasSequenceGap
                local v1 = false

                if hasSequenceGap ~= nil then
                    v1 = hasSequenceGap()
                end

                if v1 == u52 then
                    return
                end

                u52 = v1
                u53 = false
                u62 = u62 + 1
                local u10 = u62

                if v1 then
                    task.delay(
                        u19,
                        function()
                            -- Line: 185
                            -- upvalues: u10 (val), u62 (upval), u49 (upval), a2 (upval), a1 (upval), a1_2 (upval)
                            -- upvalues: u52 (upval), u53 (upval), u50 (upval), u57 (upval), u26 (upval), u125 (upval)
                            -- upvalues: u51 (upval), u70 (upval)
                            if u10 == u62 then
                                local isDone = u49

                                if not isDone then
                                    isDone = a2.state(false).isDone

                                    if not isDone then
                                        isDone = true

                                        if a1.getCasSessionId() == a1_2 then
                                            isDone = false

                                            if a2.isCurrentOwner ~= nil then
                                                isDone = not a2.isCurrentOwner()
                                            end
                                        end
                                    end
                                end

                                if not isDone and u52 then
                                    u53 = true
                                    local isDone_2 = u49

                                    if not isDone_2 then
                                        isDone_2 = a2.state(false).isDone

                                        if not isDone_2 then
                                            isDone_2 = true

                                            if a1.getCasSessionId() == a1_2 then
                                                isDone_2 = false

                                                if a2.isCurrentOwner ~= nil then
                                                    isDone_2 = not a2.isCurrentOwner()
                                                end
                                            end
                                        end
                                    end

                                    if isDone_2 then
                                        if not u50 then
                                            return
                                        end

                                        u50 = false
                                        u57 = u26
                                        u125 = u125 + 1

                                        return
                                    end

                                    if not u51 and not u53 then
                                        if not u50 then
                                            return
                                        end

                                        u50 = false
                                        u57 = u26
                                        u125 = u125 + 1

                                        return
                                    end

                                    if u50 then
                                        return
                                    end

                                    local isDone_3 = u49

                                    if not isDone_3 then
                                        isDone_3 = a2.state(false).isDone

                                        if not isDone_3 then
                                            isDone_3 = true

                                            if a1.getCasSessionId() == a1_2 then
                                                isDone_3 = false

                                                if a2.isCurrentOwner ~= nil then
                                                    isDone_3 = not a2.isCurrentOwner()
                                                end
                                            end
                                        end
                                    end

                                    if isDone_3 then
                                        return
                                    end

                                    u50 = true
                                    u57 = u26

                                    u70(0)
                                end
                            end
                        end
                    )
                end

                local isDone = u49

                if not isDone then
                    isDone = a2.state(false).isDone

                    if not isDone then
                        isDone = true

                        if a1.getCasSessionId() == a1_2 then
                            isDone = false

                            if a2.isCurrentOwner ~= nil then
                                isDone = not a2.isCurrentOwner()
                            end
                        end
                    end
                end

                if isDone then
                    if not u50 then
                        return
                    end

                    u50 = false
                    u57 = u26
                    u125 = u125 + 1

                    return
                end

                if not u51 and not u53 then
                    if not u50 then
                        return
                    end

                    u50 = false
                    u57 = u26
                    u125 = u125 + 1

                    return
                end

                if u50 then
                    return
                end

                local isDone_2 = u49

                if not isDone_2 then
                    isDone_2 = a2.state(false).isDone

                    if not isDone_2 then
                        isDone_2 = true

                        if a1.getCasSessionId() == a1_2 then
                            isDone_2 = false

                            if a2.isCurrentOwner ~= nil then
                                isDone_2 = not a2.isCurrentOwner()
                            end
                        end
                    end
                end

                if isDone_2 then
                    return
                end

                u50 = true
                u57 = u26

                u70(0)
            end

            function u79(a1_3)
                -- Line: 197
                -- upvalues: u60 (ref), u61 (ref), u49 (ref), a2 (val), a1 (upval), a1_2 (val), u12 (val), u59 (ref)
                -- upvalues: u79 (ref), u51 (ref), u50 (ref), u57 (ref), u26 (val), u125 (ref), u53 (ref), u70 (ref)
                -- types: a1_3: number
                if u60 then
                    return
                end

                u60 = true
                local u3 = u61

                task.delay(
                    a1_3,
                    function()
                        -- Line: 203
                        -- upvalues: u60 (upval), u3 (val), u61 (upval), u49 (upval), a2 (upval), a1 (upval)
                        -- upvalues: a1_2 (upval), u12 (upval), u59 (upval), u79 (upval), u51 (upval), u50 (upval)
                        -- upvalues: u57 (upval), u26 (upval), u125 (upval), u53 (upval), u70 (upval)
                        u60 = false

                        if u3 == u61 then
                            local isDone = u49

                            if not isDone then
                                isDone = a2.state(false).isDone

                                if not isDone then
                                    isDone = true

                                    if a1.getCasSessionId() == a1_2 then
                                        isDone = false

                                        if a2.isCurrentOwner ~= nil then
                                            isDone = not a2.isCurrentOwner()
                                        end
                                    end
                                end
                            end

                            if not isDone then
                                local v1 = u12 - (os.clock() - u59)

                                if v1 > 0 then
                                    u79(v1)
                                    return
                                end

                                u51 = true
                                local isDone_2 = u49

                                if not isDone_2 then
                                    isDone_2 = a2.state(false).isDone

                                    if not isDone_2 then
                                        isDone_2 = true

                                        if a1.getCasSessionId() == a1_2 then
                                            isDone_2 = false

                                            if a2.isCurrentOwner ~= nil then
                                                isDone_2 = not a2.isCurrentOwner()
                                            end
                                        end
                                    end
                                end

                                if isDone_2 then
                                    if not u50 then
                                        return
                                    end

                                    u50 = false
                                    u57 = u26
                                    u125 = u125 + 1

                                    return
                                end

                                if not u51 and not u53 then
                                    if not u50 then
                                        return
                                    end

                                    u50 = false
                                    u57 = u26
                                    u125 = u125 + 1

                                    return
                                end

                                if u50 then
                                    return
                                end

                                local isDone_3 = u49

                                if not isDone_3 then
                                    isDone_3 = a2.state(false).isDone

                                    if not isDone_3 then
                                        isDone_3 = true

                                        if a1.getCasSessionId() == a1_2 then
                                            isDone_3 = false

                                            if a2.isCurrentOwner ~= nil then
                                                isDone_3 = not a2.isCurrentOwner()
                                            end
                                        end
                                    end
                                end

                                if isDone_3 then
                                    return
                                end

                                u50 = true
                                u57 = u26

                                u70(0)
                            end
                        end
                    end
                )
            end

            local function noteRtnActivity()
                -- Line: 219
                -- upvalues: u59 (ref), u51 (ref), u49 (ref), a2 (val), a1 (upval), a1_2 (val), u50 (ref), u57 (ref)
                -- upvalues: u26 (val), u125 (ref), u53 (ref), u70 (ref), u79 (ref), u12 (val)
                u59 = os.clock()
                u51 = false
                local isDone = u49

                if not isDone then
                    isDone = a2.state(false).isDone

                    if not isDone then
                        isDone = true

                        if a1.getCasSessionId() == a1_2 then
                            isDone = false

                            if a2.isCurrentOwner ~= nil then
                                isDone = not a2.isCurrentOwner()
                            end
                        end
                    end
                end

                if not isDone then
                    local isDone_2

                    if u51 then
                        if not u50 then
                            isDone_2 = u49

                            if not isDone_2 then
                                isDone_2 = a2.state(false).isDone

                                if not isDone_2 then
                                    isDone_2 = true

                                    if a1.getCasSessionId() == a1_2 then
                                        isDone_2 = false

                                        if a2.isCurrentOwner ~= nil then
                                            isDone_2 = not a2.isCurrentOwner()
                                        end
                                    end
                                end
                            end

                            if not isDone_2 then
                                u50 = true
                                u57 = u26

                                u70(0)
                            end
                        end
                    elseif not u53 then
                        if u50 then
                            u50 = false
                            u57 = u26
                            u125 = u125 + 1
                        end
                    elseif not u50 then
                        isDone_2 = u49

                        if not isDone_2 then
                            isDone_2 = a2.state(false).isDone

                            if not isDone_2 then
                                isDone_2 = true

                                if a1.getCasSessionId() == a1_2 then
                                    isDone_2 = false

                                    if a2.isCurrentOwner ~= nil then
                                        isDone_2 = not a2.isCurrentOwner()
                                    end
                                end
                            end
                        end

                        if not isDone_2 then
                            u50 = true
                            u57 = u26

                            u70(0)
                        end
                    end
                elseif u50 then
                    u50 = false
                    u57 = u26
                    u125 = u125 + 1
                end

                u79(u12)
            end

            function u70(a1_3)
                -- Line: 226
                -- upvalues: u125 (ref), u50 (ref), u49 (ref), a2 (val), a1 (upval), a1_2 (val)
                -- upvalues: FFlagBuildExperienceHistoryPollTelemetry (upval), u51 (ref), u53 (ref)
                -- upvalues: pollSessionHistory (upval), afterSequenceId (val), u4 (val), shouldStopPolling (val)
                -- upvalues: u57 (ref), u26 (val), refreshSequenceGapState (val), u70 (ref), u34 (ref)
                -- upvalues: constants (upval)
                -- types: a1_3: number
                u125 = u125 + 1
                local u3 = u125

                task.delay(
                    a1_3,
                    function()
                        -- Line: 229
                        -- upvalues: u3 (val), u125 (upval), u50 (upval), u49 (upval), a2 (upval), a1 (upval)
                        -- upvalues: a1_2 (upval), FFlagBuildExperienceHistoryPollTelemetry (upval), u51 (upval)
                        -- upvalues: u53 (upval), pollSessionHistory (upval), afterSequenceId (upval), u4 (upval)
                        -- upvalues: shouldStopPolling (upval), u57 (upval), u26 (upval)
                        -- upvalues: refreshSequenceGapState (upval), u70 (upval), u34 (upval), constants (upval)
                        if u3 == u125 and u50 then
                            local isDone = u49

                            if not isDone then
                                isDone = a2.state(false).isDone

                                if not isDone then
                                    isDone = true

                                    if a1.getCasSessionId() == a1_2 then
                                        isDone = false

                                        if a2.isCurrentOwner ~= nil then
                                            isDone = not a2.isCurrentOwner()
                                        end
                                    end
                                end
                            end

                            if not isDone then
                                local v1 = nil
                                local v2 = nil

                                if FFlagBuildExperienceHistoryPollTelemetry then
                                    v1 = if not u51 then
                                        if not u53 then "rtn_idle" else "sequence_gap"
                                    else
                                        if not u53 then
                                            if not u53 then "rtn_idle" else "sequence_gap"
                                        else
                                            "both"
                                    local getLatestProcessedSequenceNumber = a2.getLatestProcessedSequenceNumber
                                    v2 = if getLatestProcessedSequenceNumber == nil then
                                        nil
                                    else
                                        getLatestProcessedSequenceNumber()
                                end

                                local v3 = pollSessionHistory(a1_2, afterSequenceId, u4.onDroppedChatMessage, shouldStopPolling, v1, v2)
                                local isDone_2 = u49

                                if not isDone_2 then
                                    isDone_2 = a2.state(false).isDone

                                    if not isDone_2 then
                                        isDone_2 = true

                                        if a1.getCasSessionId() == a1_2 then
                                            isDone_2 = false

                                            if a2.isCurrentOwner ~= nil then
                                                isDone_2 = not a2.isCurrentOwner()
                                            end
                                        end
                                    end
                                end

                                if isDone_2 then
                                    if not u50 then
                                        return
                                    end

                                    u50 = false
                                    u57 = u26
                                    u125 = u125 + 1

                                    return
                                end

                                refreshSequenceGapState()

                                local isDone_3 = u49

                                if not isDone_3 then
                                    isDone_3 = a2.state(false).isDone

                                    if not isDone_3 then
                                        isDone_3 = true

                                        if a1.getCasSessionId() == a1_2 then
                                            isDone_3 = false

                                            if a2.isCurrentOwner ~= nil then
                                                isDone_3 = not a2.isCurrentOwner()
                                            end
                                        end
                                    end
                                end

                                if not isDone_3 then
                                    local isDone_4

                                    if u51 then
                                        if not u50 then
                                            isDone_4 = u49

                                            if not isDone_4 then
                                                isDone_4 = a2.state(false).isDone

                                                if not isDone_4 then
                                                    isDone_4 = true

                                                    if a1.getCasSessionId() == a1_2 then
                                                        isDone_4 = false

                                                        if a2.isCurrentOwner ~= nil then
                                                            isDone_4 = not a2.isCurrentOwner()
                                                        end
                                                    end
                                                end
                                            end

                                            if not isDone_4 then
                                                u50 = true
                                                u57 = u26

                                                u70(0)
                                            end
                                        end
                                    elseif not u53 then
                                        if u50 then
                                            u50 = false
                                            u57 = u26
                                            u125 = u125 + 1
                                        end
                                    elseif not u50 then
                                        isDone_4 = u49

                                        if not isDone_4 then
                                            isDone_4 = a2.state(false).isDone

                                            if not isDone_4 then
                                                isDone_4 = true

                                                if a1.getCasSessionId() == a1_2 then
                                                    isDone_4 = false

                                                    if a2.isCurrentOwner ~= nil then
                                                        isDone_4 = not a2.isCurrentOwner()
                                                    end
                                                end
                                            end
                                        end

                                        if not isDone_4 then
                                            u50 = true
                                            u57 = u26

                                            u70(0)
                                        end
                                    end
                                elseif u50 then
                                    u50 = false
                                    u57 = u26
                                    u125 = u125 + 1
                                end

                                if not u50 then
                                    return
                                end

                                u57 = if not v3 then
                                    math.min(u34, u57 * (constants.getPollBackoffMultiplier()))
                                else
                                    u26
                                u70(u57)
                            end
                        end
                    end
                )
            end

            local u93 = a2.onNotification(function()
                -- Line: 276
                -- upvalues: u59 (ref), u51 (ref), u49 (ref), a2 (val), a1 (upval), a1_2 (val), u50 (ref), u57 (ref)
                -- upvalues: u26 (val), u125 (ref), u53 (ref), u70 (ref), u79 (ref), u12 (val)
                -- upvalues: refreshSequenceGapState (val)
                u59 = os.clock()
                u51 = false
                local isDone = u49

                if not isDone then
                    isDone = a2.state(false).isDone

                    if not isDone then
                        isDone = true

                        if a1.getCasSessionId() == a1_2 then
                            isDone = false

                            if a2.isCurrentOwner ~= nil then
                                isDone = not a2.isCurrentOwner()
                            end
                        end
                    end
                end

                if not isDone then
                    local isDone_2

                    if u51 then
                        if not u50 then
                            isDone_2 = u49

                            if not isDone_2 then
                                isDone_2 = a2.state(false).isDone

                                if not isDone_2 then
                                    isDone_2 = true

                                    if a1.getCasSessionId() == a1_2 then
                                        isDone_2 = false

                                        if a2.isCurrentOwner ~= nil then
                                            isDone_2 = not a2.isCurrentOwner()
                                        end
                                    end
                                end
                            end

                            if not isDone_2 then
                                u50 = true
                                u57 = u26

                                u70(0)
                            end
                        end
                    elseif not u53 then
                        if u50 then
                            u50 = false
                            u57 = u26
                            u125 = u125 + 1
                        end
                    elseif not u50 then
                        isDone_2 = u49

                        if not isDone_2 then
                            isDone_2 = a2.state(false).isDone

                            if not isDone_2 then
                                isDone_2 = true

                                if a1.getCasSessionId() == a1_2 then
                                    isDone_2 = false

                                    if a2.isCurrentOwner ~= nil then
                                        isDone_2 = not a2.isCurrentOwner()
                                    end
                                end
                            end
                        end

                        if not isDone_2 then
                            u50 = true
                            u57 = u26

                            u70(0)
                        end
                    end
                elseif u50 then
                    u50 = false
                    u57 = u26
                    u125 = u125 + 1
                end

                u79(u12)
                refreshSequenceGapState()
            end)

            refreshSequenceGapState()

            u59 = (os.clock())
            u51 = false
            local isDone = u49

            if not isDone then
                isDone = a2.state(false).isDone

                if not isDone then
                    isDone = true

                    if a1.getCasSessionId() == a1_2 then
                        isDone = false

                        if a2.isCurrentOwner ~= nil then
                            isDone = not a2.isCurrentOwner()
                        end
                    end
                end
            end

            if not isDone then
                local isDone_2

                if u51 then
                    if not u50 then
                        isDone_2 = u49

                        if not isDone_2 then
                            isDone_2 = a2.state(false).isDone

                            if not isDone_2 then
                                isDone_2 = true

                                if a1.getCasSessionId() == a1_2 then
                                    isDone_2 = false

                                    if a2.isCurrentOwner ~= nil then
                                        isDone_2 = not a2.isCurrentOwner()
                                    end
                                end
                            end
                        end

                        if not isDone_2 then
                            u50 = true
                            u57 = u26

                            u70(0)
                        end
                    end
                elseif not u53 then
                    if u50 then
                        u50 = false
                        u57 = u26
                        u125 = u125 + 1
                    end
                elseif not u50 then
                    isDone_2 = u49

                    if not isDone_2 then
                        isDone_2 = a2.state(false).isDone

                        if not isDone_2 then
                            isDone_2 = true

                            if a1.getCasSessionId() == a1_2 then
                                isDone_2 = false

                                if a2.isCurrentOwner ~= nil then
                                    isDone_2 = not a2.isCurrentOwner()
                                end
                            end
                        end
                    end

                    if not isDone_2 then
                        u50 = true
                        u57 = u26

                        u70(0)
                    end
                end
            elseif u50 then
                u50 = false
                u57 = u26
                u125 = u125 + 1
            end

            u79(u12)

            return function() -- Line: 284; upvalues: u49 (ref), u61 (ref), u62 (ref), u125 (ref), u93 (val)
                u49 = true
                u61 = u61 + 1
                u62 = u62 + 1
                u125 = u125 + 1

                u93()
            end
        end

        return {
            startPollingTurnFromHistory = startPollingTurnFromHistory,
            startPollingActiveTurn = function(a1_2, a2)
                -- Line: 293
                -- upvalues: a1 (val), startPollingTurnFromHistory (val)
                -- types: a1_2: string
                local v1 = a1.deps.getActiveTurnHandle(a1_2)

                if v1 == nil then
                    return function() -- Line: 296
                    end
                end

                return (startPollingTurnFromHistory(a1_2, v1, a2))
            end,
        }
    end,
}