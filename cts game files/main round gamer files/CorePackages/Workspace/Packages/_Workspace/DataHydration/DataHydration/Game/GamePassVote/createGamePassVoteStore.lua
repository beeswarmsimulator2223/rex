-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GamePassVote.createGamePassVoteStore
-- Decompile time: 9.79 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local Signals = require(Parent.Signals)
local StatusCodes = require(Parent.Http).StatusCodes
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)

local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local GamePassVoteDerivedFields = require(script.Parent.GamePassVoteDerivedFields)

require(script.Parent.GamePassVoteStoreTypes)

local requestGamePassVote = require(script.Parent.requestGamePassVote)

local function countFor(a1, a2) -- Line: 26; types: a1: boolean?, a2: boolean
    if a1 == a2 then
        return 1
    end

    return 0
end

local function applyUserVote(a1, a2) -- Line: 31; types: a2: boolean?
    return {
        totalUpVotes = math.max(0, a1.totalUpVotes - (if a1.userVote ~= true then 0 else 1) + (if a2 ~= true then 0 else 1)),
        totalDownVotes = math.max(0, a1.totalDownVotes - (if a1.userVote ~= false then 0 else 1) + (if a2 ~= false then 0 else 1)),
        userVote = a2,
    }
end

return function(a1)
    -- Line: 47
    -- upvalues: DataHydrationUtils (val), createDataCache (val), FFlagDataHydrationAccountReset (val), Signals (val)
    -- upvalues: applyUserVote (val), requestGamePassVote (val), StatusCodes (val), logResponseError (val)
    -- upvalues: DiscoveryEventErrorLogger (val), GamePassVoteDerivedFields (val)
    -- types: a1: table?
    local observeLocalPlayerUserId = a1 and a1.observeLocalPlayerUserId
        or DataHydrationUtils.observeLocalPlayerUserId
    local u14 = createDataCache(
        nil,
        nil,
        if not FFlagDataHydrationAccountReset then nil else {observeLocalUser = false}
    )
    local u15 = {}
    local u16 = {}
    local u17 = {}
    local u18 = {}
    local u19 = {}
    local u20 = 0

    local function nextSequence(a1) -- Line: 69; upvalues: u15 (val); types: a1: string
        local v1 = (u15[a1] or 0) + 1
        u15[a1] = v1

        return v1
    end

    local function confirm(a1, a2, a3) -- Line: 75; upvalues: u19 (val), u18 (val); types: a1: string, a3: number
        if (u19[a1] or 0) < a3 then
            u18[a1] = a2
            u19[a1] = a3
        end
    end

    local function showConfirmedUnlessPending(a1)
        -- Line: 82
        -- upvalues: u18 (val), u17 (val), u14 (val)
        -- types: a1: string
        local v1 = u18[a1]

        if v1 and not u17[a1] then
            u14.replaceItem(a1, v1)
        end
    end

    local function clear()
        -- Line: 177
        -- upvalues: u20 (ref), u15 (val), u19 (val), u18 (val), u16 (val), u17 (val), u14 (val)
        u20 = u20 + 1

        for i, j in u15 do
            u15[i] = j + 1
            u19[i] = j + 1
        end

        table.clear(u18)
        table.clear(u16)
        table.clear(u17)
        u14.clear()
    end

    local u32 = observeLocalPlayerUserId(clear)

    return {
        getGamePassVote = function(a1) -- Line: 197; upvalues: u14 (val); types: a1: string
            return (u14.getItem(a1))
        end,
        updateGamePassVotes = function(a1) -- Line: 90; upvalues: u15 (val), u19 (val), u18 (val), u17 (val), u14 (val); types: a1: table
            local v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                v1 = (u15[i] or 0) + 1
                u15[i] = v1

                if (u19[i] or 0) < v1 then
                    u18[i] = j
                    u19[i] = v1
                end

                if not u17[i] then
                    v2[i] = j
                end
            end

            u14.replaceItems(v2)
        end,
        markGamePassVoteUnavailable = function(a1) -- Line: 103; upvalues: u18 (val), u19 (val), u15 (val), u14 (val); types: a1: string
            u18[a1] = nil
            local v1 = (u15[a1] or 0) + 1
            u15[a1] = v1
            u19[a1] = v1

            u14.replaceItem(a1, nil)
        end,
        updateUserVote = function(a1, a2, a3)
            -- Line: 109
            -- upvalues: Signals (upval), u15 (val), u20 (ref), u16 (val), u17 (val), u18 (val), u14 (val)
            -- upvalues: applyUserVote (upval), requestGamePassVote (upval), u19 (val), StatusCodes (upval)
            -- upvalues: logResponseError (upval), DiscoveryEventErrorLogger (upval)
            -- types: a1: string, a2: boolean?, a3: boolean?
            local v1, u7 = Signals.createSignal(nil)
            local u11 = (u15[a1] or 0) + 1
            u15[a1] = u11
            local u13 = u20
            u16[a1] = u11
            u17[a1] = true

            local function settle()
                -- Line: 121
                -- upvalues: u16 (upval), a1 (val), u11 (val), u17 (upval), u18 (upval), u14 (upval)
                if u16[a1] == u11 then
                    u17[a1] = nil
                end

                local v1 = u18[a1]

                if v1 and not u17[a1] then
                    u14.replaceItem(a1, v1)
                end
            end

            local v2 = u14.getItem(a1).data(false)

            if v2 and not a3 then
                u14.replaceItem(a1, (applyUserVote(v2, a2)))
            end

            ;(requestGamePassVote(a1, a2)):andThen(
                function(a1_2)
                    -- Line: 135
                    -- upvalues: u16 (upval), a1 (val), u11 (val), a2 (val), u15 (upval), u19 (upval), u18 (upval)
                    -- upvalues: u17 (upval), u14 (upval), u7 (val)
                    local v1
                    local v2 = u16[a1] == u11
                    local v3 = a1
                    local v4 = {
                        totalUpVotes = a1_2.upVotes,
                        totalDownVotes = a1_2.downVotes,
                        userVote = a2,
                    }

                    if not v2 then
                        v1 = u11
                    else
                        v1 = (u15[a1] or 0) + 1
                        u15[a1] = v1
                    end

                    if (u19[v3] or 0) < v1 then
                        u18[v3] = v4
                        u19[v3] = v1
                    end

                    if u16[a1] == u11 then
                        u17[a1] = nil
                    end

                    v4 = u18[a1]

                    if v4 and not u17[a1] then
                        u14.replaceItem(a1, v4)
                    end

                    u7({type = "success"})
                end,
                function(a1_2)
                    -- Line: 144
                    -- upvalues: u16 (upval), a1 (val), u11 (val), StatusCodes (upval), logResponseError (upval)
                    -- upvalues: DiscoveryEventErrorLogger (upval), u17 (upval), u18 (upval), u14 (upval), u13 (val)
                    -- upvalues: u20 (upval), u7 (val)
                    local v1 = u16[a1] == u11
                    local v2 = false

                    if type(a1_2) == "table" then
                        v2 = a1_2.refused == true
                    end

                    local reasonForNotVoteable = if (if type(a1_2) ~= "table" then
                        nil
                    else
                        a1_2.StatusCode)
                        ~= StatusCodes.TOO_MANY_REQUESTS then
                        if type(a1_2) ~= "table" then nil else a1_2.reasonForNotVoteable
                    else
                        "FloodCheckThresholdMet"

                    if not v2 then
                        local StatusCode
                        logResponseError(
                            "voting-api/vote/game-pass",
                            {StatusCode = StatusCode}
                        )

                        DiscoveryEventErrorLogger.reportError(
                            "GamePassVoteStore",
                            "Failed to update game pass vote",
                            {gamePassId = a1, statusCode = StatusCode}
                        )
                    end

                    if u16[a1] == u11 then
                        u17[a1] = nil
                    end

                    local v3 = u18[a1]

                    if v3 and not u17[a1] then
                        u14.replaceItem(a1, v3)
                    end

                    if u13 ~= u20 then
                        u7({type = "superseded"})
                        return
                    end

                    if not v2 and not v1 then
                        u7({type = "superseded"})
                        return
                    end

                    u7({type = "error", reasonForNotVoteable = reasonForNotVoteable})
                end
            )

            return v1
        end,
        calculateDerivedField = GamePassVoteDerivedFields.calculateDerivedField,
        clear = clear,
        dispose = function() -- Line: 191; upvalues: u32 (val), u14 (val)
            u32()
            u14.dispose()
        end,
    }
end