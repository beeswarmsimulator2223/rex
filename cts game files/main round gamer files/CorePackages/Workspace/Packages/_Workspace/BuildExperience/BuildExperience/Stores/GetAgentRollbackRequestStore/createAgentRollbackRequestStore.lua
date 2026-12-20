-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetAgentRollbackRequestStore.createAgentRollbackRequestStore
-- Decompile time: 10.54 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)

return function() -- Line: 70; upvalues: Signals (val), Promise (val)
    local u0 = 0
    local u1 = {}
    local u2 = nil
    local u3 = nil

    local function getRequestSignal(a1) -- Line: 76; upvalues: u1 (val), Signals (upval); types: a1: number
        local v1 = u1[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(false)
            u1[a1] = {getIsPending = v2, setIsPending = v3}
        end

        return v1
    end

    local function turnStarterMatchesTarget(a1) -- Line: 93; upvalues: u2 (ref); types: a1: table
        local v1 = false

        if u2 ~= nil then
            v1 = false

            if u2.target.placeId == a1.placeId then
                v1 = true

                if a1.universeId ~= nil then
                    v1 = u2.target.universeId == a1.universeId
                end
            end
        end

        return v1
    end

    local function finishRequest(a1, a2)
        -- Line: 99
        -- upvalues: u3 (ref), u1 (val), Signals (upval)
        -- types: a1: table, a2: string?
        if u3 ~= a1 then
            return
        end

        u3 = nil
        local placeId = a1.target.placeId
        local v1 = u1[placeId]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(false)
            u1[placeId] = {getIsPending = v2, setIsPending = v3}
        end

        v1.setIsPending(false)

        if a2 == nil then
            a1.resolve()
            return
        end

        a1.reject(a2)
    end

    local function beginRequest(a1)
        -- Line: 151
        -- upvalues: u3 (ref), Promise (upval), u2 (ref), u0 (ref), u1 (val), Signals (upval)
        -- types: a1: table
        if u3 ~= nil then
            return nil, Promise.reject("agent_rollback_busy")
        end

        local v1 = false

        if u2 ~= nil then
            v1 = false

            if u2.target.placeId == a1.placeId then
                v1 = true

                if a1.universeId ~= nil then
                    v1 = u2.target.universeId == a1.universeId
                end
            end
        end

        if not v1 then
            return nil, Promise.reject("agent_rollback_no_turn_starter")
        end

        u0 = u0 + 1
        local u30 = u0
        local u31 = u2

        return u30,
            (Promise.new(function(a1_2, a2)
                -- Line: 162
                -- upvalues: u3 (upval), u30 (val), a1 (val), u31 (val), u1 (upval), Signals (upval)
                local v1 = {id = u30}
                local v2 = {}
                local universeId = if a1.universeId == nil then
                    u31.target.universeId
                else
                    a1.universeId
                v2.universeId = universeId
                v2.placeId = a1.placeId
                v1.target = v2
                v1.resolve = a1_2
                v1.reject = a2
                u3 = v1
                local placeId = a1.placeId
                v1 = u1[placeId]

                if v1 == nil then
                    local v3, v4 = Signals.createSignal(false)
                    u1[placeId] = {getIsPending = v3, setIsPending = v4}
                end

                v1.setIsPending(true)
            end))
    end

    local function setRequestData(a1, a2)
        -- Line: 177
        -- upvalues: u3 (ref), u2 (ref), u1 (val), Signals (upval)
        -- types: a1: number, a2: table
        local u2_2 = u3

        if u2_2 ~= nil and u2_2.id == a1 then
            local placeId_3, v1, v2, v3, v4
            local target = u2_2.target
            local v5 = false

            if u2 ~= nil then
                v5 = false

                if u2.target.placeId == target.placeId then
                    v5 = true

                    if target.universeId ~= nil then
                        v5 = u2.target.universeId == target.universeId
                    end
                end
            end

            if not v5 then
                if u3 == u2_2 then
                    u3 = nil
                    local placeId = u2_2.target.placeId
                    v5 = u1[placeId]

                    if v5 == nil then
                        local v6
                        v6, v2 = Signals.createSignal(false)
                        u1[placeId] = {getIsPending = v6, setIsPending = v2}
                    end

                    v5.setIsPending(false)
                    u2_2.reject("agent_rollback_start_failed")
                end

                return false
            end

            v5 = u2

            if v5 == nil then
                if u3 == u2_2 then
                    u3 = nil
                    local placeId_2 = u2_2.target.placeId
                    local v7 = u1[placeId_2]

                    if v7 == nil then
                        v2, v3 = Signals.createSignal(false)
                        u1[placeId_2] = {getIsPending = v2, setIsPending = v3}
                    end

                    v7.setIsPending(false)
                    u2_2.reject("agent_rollback_start_failed")
                end

                return false
            end

            local success, err = pcall(
                v5.startTurn,
                {
                    id = a1,
                    universeId = u2_2.target.universeId,
                    placeId = u2_2.target.placeId,
                    versionNumber = a2.versionNumber,
                    noteTitle = a2.noteTitle,
                    noteDescription = a2.noteDescription,
                },
                function() -- Line: 199; upvalues: u2_2 (val), u3 (upval), u1 (upval), Signals (upval)
                    local v1 = u2_2

                    if u3 ~= v1 then
                        return
                    end

                    u3 = nil
                    local placeId = v1.target.placeId
                    local v2 = u1[placeId]

                    if v2 == nil then
                        local v3, v4 = Signals.createSignal(false)
                        u1[placeId] = {getIsPending = v3, setIsPending = v4}
                    end

                    v2.setIsPending(false)
                    v1.resolve()
                end,
                function() -- Line: 201; upvalues: u2_2 (val), u3 (upval), u1 (upval), Signals (upval)
                    local v1 = u2_2

                    if u3 ~= v1 then
                        return
                    end

                    u3 = nil
                    local placeId = v1.target.placeId
                    local v2 = u1[placeId]

                    if v2 == nil then
                        local v3, v4 = Signals.createSignal(false)
                        u1[placeId] = {getIsPending = v3, setIsPending = v4}
                    end

                    v2.setIsPending(false)
                    v1.reject("agent_rollback_start_failed")
                end
            )

            if not success then
                if u3 == u2_2 then
                    u3 = nil
                    placeId_3 = u2_2.target.placeId
                    v3 = u1[placeId_3]

                    if v3 == nil then
                        v4, v1 = Signals.createSignal(false)
                        u1[placeId_3] = {getIsPending = v4, setIsPending = v1}
                    end

                    v3.setIsPending(false)
                    u2_2.reject("agent_rollback_start_failed")
                end
            elseif not err and u3 == u2_2 then
                u3 = nil
                placeId_3 = u2_2.target.placeId
                v3 = u1[placeId_3]

                if v3 == nil then
                    v4, v1 = Signals.createSignal(false)
                    u1[placeId_3] = {getIsPending = v4, setIsPending = v1}
                end

                v3.setIsPending(false)
                u2_2.reject("agent_rollback_start_failed")
            end

            return success and err
        end

        return false
    end

    return {
        getIsPendingForPlaceId = function(a1) -- Line: 89; upvalues: u1 (val), Signals (upval); types: a1: number
            local v1 = u1[a1]

            if v1 == nil then
                local v2, v3 = Signals.createSignal(false)
                u1[a1] = {getIsPending = v2, setIsPending = v3}
            end

            return v1.getIsPending
        end,
        registerTurnStarter = function(a1, a2, a3)
            -- Line: 112
            -- upvalues: u2 (ref), u3 (ref), u1 (val), Signals (upval)
            -- types: a1: table, a2: table, a3: function
            if u2 ~= nil and u2.registration ~= a2 then
                return false
            end

            local v1 = u3

            if v1 ~= nil then
                local placeId, v2, v3, v4

                if v1.target.placeId ~= a1.placeId then
                    if u3 == v1 then
                        u3 = nil
                        placeId = v1.target.placeId
                        v2 = u1[placeId]

                        if v2 == nil then
                            v3, v4 = Signals.createSignal(false)
                            u1[placeId] = {getIsPending = v3, setIsPending = v4}
                        end

                        v2.setIsPending(false)
                        v1.reject("agent_rollback_start_failed")
                    end
                elseif v1.target.universeId ~= a1.universeId and u3 == v1 then
                    u3 = nil
                    placeId = v1.target.placeId
                    v2 = u1[placeId]

                    if v2 == nil then
                        v3, v4 = Signals.createSignal(false)
                        u1[placeId] = {getIsPending = v3, setIsPending = v4}
                    end

                    v2.setIsPending(false)
                    v1.reject("agent_rollback_start_failed")
                end
            end

            u2 = {target = a1, registration = a2, startTurn = a3}

            return true
        end,
        unregisterTurnStarter = function(a1) -- Line: 138; upvalues: u2 (ref), u3 (ref), u1 (val), Signals (upval); types: a1: table
            if u2 ~= nil and u2.registration == a1 then
                u2 = nil
                local v1 = u3

                if v1 ~= nil then
                    if u3 ~= v1 then
                        return
                    end

                    u3 = nil
                    local placeId = v1.target.placeId
                    local v2 = u1[placeId]

                    if v2 == nil then
                        local v3, v4 = Signals.createSignal(false)
                        u1[placeId] = {getIsPending = v3, setIsPending = v4}
                    end

                    v2.setIsPending(false)
                    v1.reject("agent_rollback_start_failed")
                end
            end
        end,
        beginRequest = beginRequest,
        setRequestData = setRequestData,
        failRequest = function(a1) -- Line: 210; upvalues: u3 (ref), u1 (val), Signals (upval); types: a1: number
            local v1 = u3

            if v1 ~= nil and v1.id == a1 then
                if u3 == v1 then
                    u3 = nil
                    local placeId = v1.target.placeId
                    local v2 = u1[placeId]

                    if v2 == nil then
                        local v3, v4 = Signals.createSignal(false)
                        u1[placeId] = {getIsPending = v3, setIsPending = v4}
                    end

                    v2.setIsPending(false)
                    v1.reject("agent_rollback_start_failed")
                end

                return true
            end

            return false
        end,
        cancelRequestForPlaceId = function(a1) -- Line: 219; upvalues: u3 (ref), u1 (val), Signals (upval); types: a1: number
            local v1 = u3

            if v1 ~= nil and v1.target.placeId == a1 then
                if u3 == v1 then
                    u3 = nil
                    local placeId = v1.target.placeId
                    local v2 = u1[placeId]

                    if v2 == nil then
                        local v3, v4 = Signals.createSignal(false)
                        u1[placeId] = {getIsPending = v3, setIsPending = v4}
                    end

                    v2.setIsPending(false)
                    v1.reject("agent_rollback_cancelled")
                end

                return true
            end

            return false
        end,
        request = function(a1, a2)
            -- Line: 228
            -- upvalues: beginRequest (val), setRequestData (val)
            -- types: a1: table, a2: table
            local v1, v2 = beginRequest(a1)

            if v1 ~= nil then
                setRequestData(v1, a2)
            end

            return v2
        end,
        reset = function() -- Line: 236; upvalues: u3 (ref), u1 (val), Signals (upval), u2 (ref)
            local v1 = u3

            if v1 ~= nil and u3 == v1 then
                u3 = nil
                local placeId = v1.target.placeId
                local v2 = u1[placeId]

                if v2 == nil then
                    local v3, v4 = Signals.createSignal(false)
                    u1[placeId] = {getIsPending = v3, setIsPending = v4}
                end

                v2.setIsPending(false)
                v1.reject("agent_rollback_start_failed")
            end

            u2 = nil
        end,
    }
end