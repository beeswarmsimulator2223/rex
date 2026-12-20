-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.UserGameVotes.FetchUserGameVotes
-- Decompile time: 3.38 ms

local GameVotesRodux = script:FindFirstAncestor("GameVotesRodux")
local Parent = GameVotesRodux.Parent
local Promise = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local Logging = require(Parent.AppCommonLib).Logging
local SetNetworkingErrorToast = require(Parent.RobloxAppToastsRodux).Thunks.SetNetworkingErrorToast
local GetUserGameVotes = require(GameVotesRodux.UserGameVotes.GetUserGameVotes)
local SetUserGameVotes = require(GameVotesRodux.UserGameVotes.SetUserGameVotes)
local VoteStatus = require(GameVotesRodux.Enums.VoteStatus)

local function getUserVoteStatus(a1) -- Line: 11; upvalues: VoteStatus (val)
    if a1 == true then
        return VoteStatus.VotedUp
    end

    if a1 == false then
        return VoteStatus.VotedDown
    end

    if a1 == nil then
        return VoteStatus.NotVoted
    end

    return nil
end

local v1 = {}

local function fetchKeymapper(a1) -- Line: 24
    return "luaapp.gamesapi.user-game-votes" .. a1
end

function v1.Fetch(a1, a2)
    -- Line: 28
    -- upvalues: PerformFetch (val), GetUserGameVotes (val), VoteStatus (val), SetUserGameVotes (val), Logging (val)
    -- upvalues: Promise (val), SetNetworkingErrorToast (val)
    local v1 = string.format("FetchUserGameVotes thunk expects universeId to be a string, was %s", (type(a2)))
    assert(type(a2) == "string", v1)

    return PerformFetch.Single(
        "luaapp.gamesapi.user-game-votes" .. a2,
        function(a1_2)
            -- Line: 34
            -- upvalues: GetUserGameVotes (upval), a1 (val), a2 (val), VoteStatus (upval), SetUserGameVotes (upval)
            -- upvalues: Logging (upval), Promise (upval), SetNetworkingErrorToast (upval)
            return (GetUserGameVotes(a1, a2)):andThen(
                function(a1)
                    -- Line: 35
                    -- upvalues: VoteStatus (upval), a1_2 (val), SetUserGameVotes (upval), a2 (upval), Logging (upval)
                    -- upvalues: Promise (upval)
                    local responseBody = a1.responseBody

                    if responseBody ~= nil
                        and responseBody.canVote ~= nil
                        and responseBody.reasonForNotVoteable ~= nil then
                        local userVote = responseBody.userVote
                        local VotedUp = if userVote ~= true then
                            if userVote ~= false then
                                if userVote ~= nil then nil else VoteStatus.NotVoted
                            else
                                VoteStatus.VotedDown
                        else
                            VoteStatus.VotedUp

                        if VotedUp then
                            a1_2:dispatch((SetUserGameVotes(a2, responseBody.canVote, VotedUp, responseBody.reasonForNotVoteable)))
                            return Promise.resolve(a1)
                        end

                        Logging.warn("Response from GetUserGameVotes is malformed!")

                        return Promise.reject({HttpError = Enum.HttpError.OK})
                    end

                    Logging.warn("Response from GetUserGameVotes is malformed!")

                    return Promise.reject({HttpError = Enum.HttpError.OK})
                end,
                function(a1) -- Line: 53; upvalues: a1_2 (val), SetNetworkingErrorToast (upval), Promise (upval)
                    a1_2:dispatch((SetNetworkingErrorToast(a1)))
                    return Promise.reject(a1)
                end
            )
        end
    )
end

function v1.GetFetchingStatus(a1, a2) -- Line: 60; upvalues: PerformFetch (val)
    return PerformFetch.GetStatus(a1, "luaapp.gamesapi.user-game-votes" .. a2)
end

return v1