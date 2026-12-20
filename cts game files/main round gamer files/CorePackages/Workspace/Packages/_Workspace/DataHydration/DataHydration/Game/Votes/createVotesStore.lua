-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Votes.createVotesStore
-- Decompile time: 13.12 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)
local Dash = require(Parent.Dash)
local Signals = require(Parent.Signals)
local HttpService = game:GetService("HttpService")
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local VotesStoreTypes = require(script.Parent.VotesStoreTypes)
local VotesUtils = require(script.Parent.VotesUtils)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local StatusCodes = require(Parent.Http).StatusCodes
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local fetchVotes = require(script.Parent.fetchVotes)
local fetchUserVote = require(script.Parent.fetchUserVote)
local requestUserVoteUpdate = require(script.Parent.requestUserVoteUpdate)
local SharedFlags = require(Parent.SharedFlags)
local ReasonNotVoteable = VotesStoreTypes.ReasonNotVoteable
local FFlagLuaAppInExperienceDetailsPrompt = require(Parent.SharedFlags).FFlagLuaAppInExperienceDetailsPrompt
local FFlagLuaAppDataHydrationUpdateItem = SharedFlags.FFlagLuaAppDataHydrationUpdateItem
local getGameInfoStore = require(DataHydration.Game.GameInfo.getGameInfoStore)
local u82 = game:DefineFastInt("USER_VOTE_CACHE_TTL_SECONDS", 600)

return function()
    -- Line: 37
    -- upvalues: createDataCache (val), createDataResolver (val), Dash (val), fetchVotes (val)
    -- upvalues: FFlagLuaAppInExperienceDetailsPrompt (val), VotesUtils (val), u82 (val), logResponseError (val)
    -- upvalues: fetchUserVote (val), VotesStoreTypes (val), DiscoveryEventErrorLogger (val), Signals (val), Cryo (val)
    -- upvalues: getGameInfoStore (val), requestUserVoteUpdate (val), HttpService (val), ReasonNotVoteable (val)
    -- upvalues: StatusCodes (val), FFlagLuaAppDataHydrationUpdateItem (val)
    local u1 = createDataCache()
    local u5 = createDataResolver({
        cache = u1,
        fetchFn = function(a1)
            -- Line: 41
            -- upvalues: Dash (upval), fetchVotes (upval), FFlagLuaAppInExperienceDetailsPrompt (upval)
            -- upvalues: VotesUtils (upval)
            -- types: a1: table
            local v1 = Dash.keys(a1)
            return ((fetchVotes(v1)):andThen(function(a1)
                -- Line: 46
                -- upvalues: FFlagLuaAppInExperienceDetailsPrompt (upval), Dash (upval), VotesUtils (upval)
                if not a1 then
                    error("No response")
                end

                if not a1.responseBody or not a1.responseBody.data then
                    if not FFlagLuaAppInExperienceDetailsPrompt then
                        error((("Response Code: %*"):format(a1.reponseCode)))
                    else
                        error((("Response Code: %*"):format(a1.responseCode)))
                    end
                end

                local u24 = {}
                local data = a1.responseBody.data

                Dash.forEach(
                    data,
                    function(a1) -- Line: 60; upvalues: VotesUtils (upval), u24 (val)
                        local v1 = nil
                        local upVotes = a1.upVotes
                        local downVotes = a1.downVotes

                        if typeof(upVotes) == "number" and typeof(downVotes) == "number" then
                            v1 = VotesUtils.calculateRating(upVotes, downVotes)
                        end

                        u24[(tostring(a1.id))] = {upVotes = upVotes, downVotes = downVotes, rating = v1}
                    end
                )

                return u24
            end)):catch(function(a1) -- Line: 76
                error((("Error requesting votes: %*"):format(a1)))
            end)
        end,
    })
    local u8 = createDataCache(u82)
    local u13 = createDataResolver({
        supportsMultiGet = false,
        supportsMutations = true,
        cache = u8,
        logError = function(a1) -- Line: 87; upvalues: logResponseError (upval)
            logResponseError("v1/games/votes/user", a1)
        end,
        fetchFn = function(a1, a2)
            -- Line: 90
            -- upvalues: fetchUserVote (upval), VotesStoreTypes (upval), DiscoveryEventErrorLogger (upval)
            -- types: a1: string
            return (fetchUserVote(a1)):andThen(function(a1_2)
                -- Line: 94
                -- upvalues: VotesStoreTypes (upval), DiscoveryEventErrorLogger (upval), a1 (val)
                local responseBody = a1_2.responseBody

                if not VotesStoreTypes.userVoteResponseValidator(responseBody) then
                    DiscoveryEventErrorLogger.reportError(
                        "createVotesStore",
                        "Invalid user vote response",
                        {universeId = a1, responseBody = responseBody}
                    )

                    error({StatusCode = a1_2.responseCode})
                end

                return responseBody
            end)
        end,
    })

    return {
        fetchVote = u5.fetchItem,
        fetchVotes = u5.fetchItems,
        getVote = u5.getCachedItem,
        getVotes = u5.getCachedItems,
        getAndFetchVote = u5.getAndFetchItem,
        getAndFetchVotes = u5.getAndFetchItems,
        fetchUserVote = u13.fetchItem,
        fetchUserVotes = u13.fetchItems,
        getUserVote = u13.getOptimisticCachedItem,
        getUserVotes = u13.getOptimisticCachedItems,
        getAndFetchUserVote = u13.getOptimisticAndFetchItem,
        getAndFetchUserVotes = u13.getOptimisticAndFetchItems,
        updateUserVote = function(a1, a2)
            -- Line: 111
            -- upvalues: Signals (upval), u13 (val), u1 (val), Cryo (upval), VotesUtils (upval)
            -- upvalues: getGameInfoStore (upval), requestUserVoteUpdate (upval), HttpService (upval)
            -- upvalues: VotesStoreTypes (upval), ReasonNotVoteable (upval), StatusCodes (upval)
            -- upvalues: DiscoveryEventErrorLogger (upval), logResponseError (upval)
            -- types: a1: string, a2: boolean?
            local v1, u6 = Signals.createSignal(nil)
            local v2, v3 = u13.getOptimisticCachedItem(a1)
            local v4 = v2 and v2.data(false)
            local userVote = if not v4 then nil else v4.userVote
            local v5 = u1.getItem(a1)
            local u28 = v5

            if u28 then
                u28 = v5.data(false)
            end

            if not v3 and v4 and not v4.canVote then
                u6({type = "error", reasonForNotVoteable = v4.reasonForNotVoteable})
                return v1
            end

            local v6 = {}
            local None = if a2 ~= nil then a2 else Cryo.None
            v6.userVote = None

            u13.setMutation(a1, v6)

            if u28 then
                local v7 = if userVote ~= true then 0 else 1
                local v8 = if userVote ~= false then 0 else 1
                local v9 = if a2 ~= true then 0 else 1
                local v10 = if a2 ~= false then 0 else 1
                local v11 = v9 - v7
                local v12 = v10 - v8
                local v13 = u28.upVotes + v11
                local v14 = u28.downVotes + v12
                v13 = math.max(0, v13)
                v14 = math.max(0, v14)
                local v15 = {
                    upVotes = v13,
                    downVotes = v14,
                    rating = VotesUtils.calculateRating(v13, v14),
                }

                u1.updateItem(a1, v15)
            end

            local u146 = getGameInfoStore(false).applyVoteChange(a1, userVote, a2)
            ;((requestUserVoteUpdate(a1, a2)):andThen(function(a1_2)
                -- Line: 169
                -- upvalues: u13 (upval), a1 (val), u6 (val), a2 (val)
                u13.commitMutation(a1)
                u6({type = "success", userVote = a2})
            end)):catch(function(a1_2)
                -- Line: 176
                -- upvalues: u13 (upval), a1 (val), u28 (val), u1 (upval), u146 (ref), getGameInfoStore (upval)
                -- upvalues: HttpService (upval), VotesStoreTypes (upval), ReasonNotVoteable (upval)
                -- upvalues: StatusCodes (upval), u6 (val), DiscoveryEventErrorLogger (upval), logResponseError (upval)
                u13.clearMutation(a1)

                if u28 then
                    u1.updateItem(a1, u28)
                end

                if u146 then
                    getGameInfoStore(false).updateGameInfo(a1, u146)
                end

                local StatusCode = if type(a1_2) ~= "table" then
                    nil
                else
                    if not a1_2.StatusCode then nil else a1_2.StatusCode
                local PlayGame = nil

                if StatusCode then
                    local success, err = pcall(function() -- Line: 193; upvalues: HttpService (upval), a1_2 (val)
                        return HttpService:JSONDecode(a1_2.Body)
                    end)

                    if success and err and err.errors then
                        for i, v in ipairs(err.errors) do
                            if v.code == VotesStoreTypes.PLAY_GAME_ERROR_CODE then
                                PlayGame = ReasonNotVoteable.PlayGame
                            end
                        end
                    end

                    if StatusCode == StatusCodes.TOO_MANY_REQUESTS then
                        PlayGame = ReasonNotVoteable.FloodCheckThresholdMet
                    end
                end

                u6({type = "error", reasonForNotVoteable = PlayGame})

                local StatusMessage = if type(a1_2) ~= "table" then
                    nil
                else
                    if not a1_2.StatusMessage then nil else a1_2.StatusMessage
                DiscoveryEventErrorLogger.reportError(
                    "updateUserVote",
                    "Error updating user vote",
                    {universeId = a1, statusCode = StatusCode, statusMessage = StatusMessage}
                )

                logResponseError(
                    "v1/games/votes/user-votes",
                    {StatusCode = StatusCode}
                )
            end)

            return v1
        end,
        updateVoteItem = if not FFlagLuaAppDataHydrationUpdateItem then
            nil
        else
            function(a1, a2, a3)
                -- Line: 269
                -- upvalues: u1 (val), VotesUtils (upval)
                -- types: a1: string, a2: number, a3: number
                u1.updateItem(
                    a1,
                    {
                        downVotes = a2,
                        upVotes = a3,
                        rating = VotesUtils.calculateRating(a3, a2),
                    }
                )
            end,
        updateVoteItems = function(a1) -- Line: 226; upvalues: VotesUtils (upval), u1 (val); types: a1: table
            local v1
            local v2 = {}

            for i, j in a1 do
                v1 = {
                    upVotes = j.upVotes,
                    downVotes = j.downVotes,
                    rating = VotesUtils.calculateRating(j.upVotes, j.downVotes),
                }
                v2[i] = v1
            end

            u1.updateItems(v2)
        end,
        updateUserVoteItem = if not FFlagLuaAppDataHydrationUpdateItem then nil else u8.updateItem,
        updateUserVoteItems = u8.updateItems,
        clear = function() -- Line: 239; upvalues: u1 (val), u5 (val), u8 (val), u13 (val)
            u1.clear()
            u5.clear()
            u8.clear()
            u13.clear()
        end,
        dispose = function() -- Line: 246; upvalues: u1 (val), u5 (val), u13 (val)
            u1.dispose()
            u5.dispose()
            u13.dispose()
        end,
    }
end