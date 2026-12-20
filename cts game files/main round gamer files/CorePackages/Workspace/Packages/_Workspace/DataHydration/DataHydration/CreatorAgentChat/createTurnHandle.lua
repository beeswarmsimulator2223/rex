-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.createTurnHandle
-- Decompile time: 19.46 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local createSignal = (require(Parent.Signals)).createSignal
local AcpProtocol = require(script.Parent.Acp.AcpProtocol)
local turnState = require(script.Parent.turnState)

require(script.Parent.types)

local decodeFundingError = require(script.Parent.decodeFundingError)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagBuildExperiencePromptFailureTelemetry = require(Parent.SharedFlags).FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceLibrary = (require(Parent.SharedFlags)).FFlagBuildExperienceLibrary

return function(a1, a2, a3, a4, a5)
    -- Line: 46
    -- upvalues: createSignal (val), turnState (val), FFlagDataHydrationAccountReset (val), decodeFundingError (val)
    -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (val), AcpProtocol (val), FFlagBuildExperienceLibrary (val)
    -- types: a1: string, a3: function, a5: table?
    local u14, u15 = createSignal(a4 or turnState.createEmptyTurnState(a1, a2))
    local u16 = nil
    local u17 = {}
    local u18 = {}
    local u19 = 1
    local u20 = {}
    local u51 = nil
    local u56 = nil
    local u57 = 0
    local u24 = nil

    local function noteProcessedSequenceNumber(a1)
        -- Line: 65
        -- upvalues: u20 (val), u51 (ref), u56 (ref), u57 (ref)
        -- types: a1: number
        if u20[a1] == true then
            return false
        end

        u20[a1] = true

        if u51 == nil then
            u51 = a1
            u56 = a1
        elseif u51 < a1 then
            u57 = u57 + (a1 - u51 - 1)
            u51 = a1
        elseif not (a1 < u56) then
            u57 = u57 - 1
        else
            u57 = u57 + (u56 - a1 - 1)
            u56 = a1
        end

        return true
    end

    local function hasSequenceGap() -- Line: 86; upvalues: u57 (ref)
        return u57 > 0
    end

    if a5 ~= nil then
        for i, j in a5 do
            if typeof(j) == "number" and u20[j] ~= true then
                u20[j] = true

                if u51 == nil then
                    u51 = j
                    u56 = j
                elseif u51 < j then
                    u57 = u57 + (j - u51 - 1)
                    u51 = j
                elseif not (j < u56) then
                    u57 = u57 - 1
                else
                    u57 = u57 + (u56 - j - 1)
                    u56 = j
                end
            end
        end
    end

    local function fireUpdateHandlers(a1, a2) -- Line: 117; upvalues: u18 (val); types: a2: number?
        local err, success

        for i, j in u18 do
            success, err = pcall(function() -- Line: 119; upvalues: j (val), a1 (val), a2 (val)
                j(a1, a2)
            end)

            if not success then
                warn(("CreatorAgentClient onUpdate handler errored: %s"):format((tostring(err))))
            end
        end
    end

    local function mutate(a1) -- Line: 129; upvalues: u15 (val); types: a1: function
        u15(function(a1_2) -- Line: 130; upvalues: a1 (val)
            if a1_2.isDone then
                return a1_2
            end

            local v1 = table.clone(a1_2)
            a1(v1)

            return v1
        end)
    end

    local function fireHandlers(a1) -- Line: 140; upvalues: u17 (val)
        local err, success

        for i, j in u17 do
            success, err = pcall(function() -- Line: 143; upvalues: j (val), a1 (val)
                j(a1)
            end)

            if not success then
                warn(("CreatorAgentClient onNotification handler errored: %s"):format((tostring(err))))
            end
        end
    end

    local function completeFromResponse(a1)
        -- Line: 152
        -- upvalues: FFlagDataHydrationAccountReset (upval), decodeFundingError (upval)
        -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), u15 (val)
        if a1.error then
            local error = a1.error

            local function u3(a1)
                -- Line: 155
                -- upvalues: error (val), FFlagDataHydrationAccountReset (upval), decodeFundingError (upval)
                -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval)
                a1.error = tostring(error.message or "JSON-RPC error")
                a1.errorCode = tonumber(error.code)

                if FFlagDataHydrationAccountReset then
                    local v1, v2 = decodeFundingError(error)
                    a1.fundingReason = v1
                    a1.fundingDetails = v2
                end

                if FFlagBuildExperiencePromptFailureTelemetry then
                    a1.requestFailure = {kind = "rpc_error"}
                end

                a1.status = "failed"
                a1.isDone = true
            end

            u15(function(a1) -- Line: 130; upvalues: u3 (val)
                if a1.isDone then
                    return a1
                end

                local v1 = table.clone(a1)
                u3(v1)

                return v1
            end)
        end
    end

    local function getEventSequenceId(a1, a2) -- Line: 170
        local sequenceId = a1.sequenceId

        if typeof(sequenceId) == "number" then
            return sequenceId
        end

        local sequenceNumber = if a2 == nil then nil else a2.sequenceNumber

        if typeof(sequenceNumber) == "number" then
            return sequenceNumber
        end

        return nil
    end

    local function applyTerminalUpdate(a1) -- Line: 184; upvalues: u14 (val), u15 (val)
        local u5 = false

        if a1.sessionUpdate == "state_change" then
            u5 = a1.state == "idle"
        end

        if not u5 and u14(false).status ~= "queued" then
            return
        end

        local function u11(a1_2) -- Line: 189; upvalues: u5 (val), a1 (val)
            if a1_2.status == "queued" then
                a1_2.status = "streaming"
            end

            if u5 then
                local stop_reason_2
                a1_2.stopReason = if typeof(a1.stop_reason) ~= "string" then
                    "end_turn"
                else
                    a1.stop_reason
                a1_2.status = if stop_reason_2 ~= "cancelled" then "succeeded" else "cancelled"
                a1_2.isDone = true
            end
        end

        u15(function(a1) -- Line: 130; upvalues: u11 (val)
            if a1.isDone then
                return a1
            end

            local v1 = table.clone(a1)
            u11(v1)

            return v1
        end)
    end

    local v1 = nil
    local v2 = nil

    if FFlagBuildExperienceLibrary then
        local v3, v4 = createSignal(false)
        v1 = v3
        local u96 = v4

        function v2() -- Line: 288; upvalues: u96 (ref)
            u96(true)
        end
    end

    return {
        state = u14,
        getTurnId = function() -- Line: 295; upvalues: u16 (ref)
            return u16
        end,
        onNotification = function(a1) -- Line: 99; upvalues: u19 (ref), u17 (val)
            local u1 = u19
            u19 = u19 + 1
            u17[u1] = a1

            return function() -- Line: 103; upvalues: u17 (upval), u1 (val)
                u17[u1] = nil
            end
        end,
        onUpdate = function(a1) -- Line: 108; upvalues: u19 (ref), u18 (val)
            local u1 = u19
            u19 = u19 + 1
            u18[u1] = a1

            return function() -- Line: 112; upvalues: u18 (upval), u1 (val)
                u18[u1] = nil
            end
        end,
        getLatestProcessedSequenceNumber = function() -- Line: 300; upvalues: u51 (ref)
            return u51
        end,
        hasSequenceGap = hasSequenceGap,
        noteProcessedSequenceNumber = function(a1) -- Line: 304; upvalues: u20 (val), u51 (ref), u56 (ref), u57 (ref); types: a1: number
            if u20[a1] == true then
                return
            end

            u20[a1] = true

            if u51 == nil then
                u51 = a1
                u56 = a1

                return
            end

            if u51 < a1 then
                u57 = u57 + (a1 - u51 - 1)
                u51 = a1

                return
            end

            if not (a1 < u56) then
                u57 = u57 - 1
                return
            end

            u57 = u57 + (u56 - a1 - 1)
            u56 = a1
        end,
        setHistoryBoundary = if not FFlagDataHydrationAccountReset then
            nil
        else
            function(a1) -- Line: 308; upvalues: u24 (ref); types: a1: number
                if u24 == nil then
                    u24 = a1
                end
            end,
        cancel = a3,
        isAccepted = v1,
    },
        {
            dispatchFrame = function(a1, a2, a3)
                -- Line: 202
                -- upvalues: u14 (val), AcpProtocol (upval), FFlagDataHydrationAccountReset (upval), u24 (ref)
                -- upvalues: u20 (val), u51 (ref), u56 (ref), u57 (ref), u16 (ref), turnState (upval), u15 (val)
                -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), fireUpdateHandlers (val)
                -- upvalues: fireHandlers (val), decodeFundingError (upval)
                -- types: a3: boolean?
                if u14(false).isDone then
                    return false
                end

                local v1 = false

                if a1.kind ~= "notification" then
                    if a1.kind == "response" then
                        local response = a1.response

                        if response.error then
                            local error = response.error

                            local function u147(a1)
                                -- Line: 155
                                -- upvalues: error (val), FFlagDataHydrationAccountReset (upval)
                                -- upvalues: decodeFundingError (upval)
                                -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval)
                                a1.error = tostring(error.message or "JSON-RPC error")
                                a1.errorCode = tonumber(error.code)

                                if FFlagDataHydrationAccountReset then
                                    local v1, v2 = decodeFundingError(error)
                                    a1.fundingReason = v1
                                    a1.fundingDetails = v2
                                end

                                if FFlagBuildExperiencePromptFailureTelemetry then
                                    a1.requestFailure = {kind = "rpc_error"}
                                end

                                a1.status = "failed"
                                a1.isDone = true
                            end

                            u15(function(a1) -- Line: 130; upvalues: u147 (val)
                                if a1.isDone then
                                    return a1
                                end

                                local v1 = table.clone(a1)
                                u147(v1)

                                return v1
                            end)
                        end

                        v1 = a1.response.error ~= nil
                    end

                    return v1
                end

                if a1.notification.method == AcpProtocol.Notifications.SessionUpdate then
                    local params = a1.notification.params

                    if params then
                        params = a1.notification.params.update
                    end

                    if params ~= nil then
                        local v2
                        local sequenceId = params.sequenceId

                        if typeof(sequenceId) ~= "number" then
                            local sequenceNumber = if a2 == nil then nil else a2.sequenceNumber
                            v2 = if typeof(sequenceNumber) ~= "number" then nil else sequenceNumber
                        else
                            v2 = sequenceId
                        end

                        if FFlagDataHydrationAccountReset and v2 ~= nil and u24 ~= nil and v2 <= u24 then
                            return false
                        end

                        local v3 = true

                        if v2 ~= nil then
                            if u20[v2] ~= true then
                                u20[v2] = true

                                if u51 == nil then
                                    u51 = v2
                                    u56 = v2
                                elseif u51 < v2 then
                                    u57 = u57 + (v2 - u51 - 1)
                                    u51 = v2
                                elseif not (v2 < u56) then
                                    u57 = u57 - 1
                                else
                                    u57 = u57 + (u56 - v2 - 1)
                                    u56 = v2
                                end

                                v3 = true
                            else
                                v3 = false
                            end
                        end

                        if FFlagDataHydrationAccountReset and not v3 then
                            return false
                        end

                        if u16 == nil then
                            u16 = turnState.extractTurnId(params)
                        end

                        local u82 = false

                        if params.sessionUpdate == "state_change" then
                            u82 = params.state == "idle"
                        end

                        if u82 or u14(false).status == "queued" then
                            local function u88(a1) -- Line: 189; upvalues: u82 (val), params (val)
                                if a1.status == "queued" then
                                    a1.status = "streaming"
                                end

                                if u82 then
                                    local stop_reason_2
                                    a1.stopReason = if typeof(params.stop_reason) ~= "string" then
                                        "end_turn"
                                    else
                                        params.stop_reason
                                    a1.status = if stop_reason_2 ~= "cancelled" then "succeeded" else "cancelled"
                                    a1.isDone = true
                                end
                            end

                            u15(function(a1) -- Line: 130; upvalues: u88 (val)
                                if a1.isDone then
                                    return a1
                                end

                                local v1 = table.clone(a1)
                                u88(v1)

                                return v1
                            end)
                        end

                        v1 = v3

                        if FFlagBuildExperiencePromptFailureTelemetry and v3 then
                            fireUpdateHandlers(params, v2)
                        end
                    end
                end

                if a3 == false then
                    return v1
                end

                fireHandlers(a1.notification)

                return v1
            end,
            noteProcessedSequenceNumber = noteProcessedSequenceNumber,
            fail = function(a1, a2, a3, a4, a5)
                -- Line: 252
                -- upvalues: FFlagDataHydrationAccountReset (upval), FFlagBuildExperiencePromptFailureTelemetry (upval)
                -- upvalues: u15 (val)
                -- types: a1: string, a2: number?
                local function u5(a1_2)
                    -- Line: 259
                    -- upvalues: a1 (val), a2 (val), FFlagDataHydrationAccountReset (upval), a4 (val), a5 (val)
                    -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), a3 (val)
                    a1_2.error = a1
                    a1_2.errorCode = a2

                    if FFlagDataHydrationAccountReset then
                        a1_2.fundingReason = a4
                        a1_2.fundingDetails = a5
                    end

                    if FFlagBuildExperiencePromptFailureTelemetry then
                        a1_2.requestFailure = a3
                    end

                    a1_2.status = "failed"
                    a1_2.isDone = true
                end

                u15(function(a1) -- Line: 130; upvalues: u5 (val)
                    if a1.isDone then
                        return a1
                    end

                    local v1 = table.clone(a1)
                    u5(v1)

                    return v1
                end)
            end,
            markCancelled = function() -- Line: 275; upvalues: u15 (val)
                local function u0(a1) -- Line: 276
                    a1.status = "cancelled"
                    a1.stopReason = "cancelled"
                    a1.isDone = true
                end

                u15(function(a1) -- Line: 130; upvalues: u0 (val)
                    if a1.isDone then
                        return a1
                    end

                    local v1 = table.clone(a1)
                    u0(v1)

                    return v1
                end)
            end,
            markAccepted = v2,
            isDone = function() -- Line: 324; upvalues: u14 (val)
                return u14(false).isDone
            end,
            requestId = a2,
        }
end