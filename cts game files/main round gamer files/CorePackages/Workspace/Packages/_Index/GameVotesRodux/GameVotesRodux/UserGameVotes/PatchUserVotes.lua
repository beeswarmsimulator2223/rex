-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.UserGameVotes.PatchUserVotes
-- Decompile time: 8.33 ms

local HttpService = game:GetService("HttpService")
local GameVotesRodux = script:FindFirstAncestor("GameVotesRodux")
local Parent = GameVotesRodux.Parent
local Promise = require(Parent.Promise)
local StatusCodes = require(Parent.Http).StatusCodes
local ReasonForNotVoteable = require(GameVotesRodux.Enums.ReasonForNotVoteable)
local VoteStatus = require(GameVotesRodux.Enums.VoteStatus)
local SetUserGameVotes = require(GameVotesRodux.UserGameVotes.SetUserGameVotes)
local GamesPatchUserVotes = require(GameVotesRodux.UserGameVotes.GamesPatchUserVotes)
local ToastType = require(Parent.ToastRodux).Enums.ToastType
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local SetGameVotes = require(GameVotesRodux.GameVotes.SetGameVotes)
local SetNetworkingErrorToast = require(Parent.RobloxAppToastsRodux).Thunks.SetNetworkingErrorToast
local PerformFetch = require(Parent.Http).PerformFetch

local function getNewGameVotes(a1, a2, a3) -- Line: 19; upvalues: VoteStatus (val)
    if a2 == a3 then
        return a1
    end

    local upVotes = a1 and a1.upVotes
    local downVotes = a1 and a1.downVotes

    if a3 == VoteStatus.VotedUp then
        upVotes = upVotes + 1

        if a2 == VoteStatus.VotedDown then
            downVotes = downVotes - 1
        end
    elseif a3 == VoteStatus.VotedDown then
        downVotes = downVotes + 1

        if a2 == VoteStatus.VotedUp then
            upVotes = upVotes - 1
        end
    elseif a3 == VoteStatus.NotVoted then
        if a2 == VoteStatus.VotedUp then
            upVotes = upVotes - 1
        elseif a2 == VoteStatus.VotedDown then
            downVotes = downVotes - 1
        end
    end

    return {upVotes = upVotes, downVotes = downVotes}
end

local function isTooManyRequestsError(a1) -- Line: 50; upvalues: StatusCodes (val)
    local v1 = a1

    if v1 then
        v1 = false

        if a1.HttpError == Enum.HttpError.OK then
            v1 = a1.StatusCode == StatusCodes.TOO_MANY_REQUESTS
        end
    end

    return v1
end

local function isPlayGameError(a1) -- Line: 54; upvalues: StatusCodes (val), HttpService (val)
    if a1
        and a1.HttpError == Enum.HttpError.OK
        and a1.StatusCode == StatusCodes.FORBIDDEN then
        local success, err = pcall(function() -- Line: 56; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONDecode(a1.Body)
        end)

        if success and err and err.errors then
            for i, v in ipairs(err.errors) do
                if v.code == 6 then
                    return true
                end
            end
        end
    end

    return false
end

local function fetchKeymapper(a1) -- Line: 70
    return "luaapp.gamesapi.patch-user-votes" .. a1
end

return {
    getNewGameVotes = getNewGameVotes,
    Patch = function(a1, a2, a3, a4)
        -- Line: 78
        -- upvalues: Promise (val), PerformFetch (val), GamesPatchUserVotes (val), getNewGameVotes (val)
        -- upvalues: SetGameVotes (val), SetUserGameVotes (val), StatusCodes (val), ReasonForNotVoteable (val)
        -- upvalues: SetCurrentToastMessage (val), ToastType (val), isPlayGameError (val), SetNetworkingErrorToast (val)
        local v1 = string.format("PatchUserVotes thunk expects universeId to be a string, was %s", (type(a2)))
        assert(type(a2) == "string", v1)

        v1 = string.format("PatchUserVotes thunk expects vote to be a string, was %s", (type(a3)))
        assert(type(a3) == "string", v1)

        v1 = string.format("PatchUserVotes thunk expects curVote to be a string, was %s", (type(a4)))
        assert(type(a4) == "string", v1)

        if a3 == a4 then
            return Promise.resolve()
        end

        return PerformFetch.Single(
            "luaapp.gamesapi.patch-user-votes" .. a2,
            function(a1_2)
                -- Line: 97
                -- upvalues: GamesPatchUserVotes (upval), a1 (val), a2 (val), a3 (val), getNewGameVotes (upval)
                -- upvalues: a4 (val), SetGameVotes (upval), SetUserGameVotes (upval), Promise (upval)
                -- upvalues: StatusCodes (upval), ReasonForNotVoteable (upval), SetCurrentToastMessage (upval)
                -- upvalues: ToastType (upval), isPlayGameError (upval), SetNetworkingErrorToast (upval)
                return (GamesPatchUserVotes(a1, a2, a3)):andThen(
                    function(a1)
                        -- Line: 98
                        -- upvalues: a1_2 (val), a2 (upval), getNewGameVotes (upval), a4 (upval), a3 (upval)
                        -- upvalues: SetGameVotes (upval), SetUserGameVotes (upval), Promise (upval)
                        local v1 = a1_2:getState().GameVotes[a2]
                        local v2 = getNewGameVotes(v1, a4, a3)

                        a1_2:dispatch((SetGameVotes(a2, v2.upVotes, v2.downVotes)))
                        a1_2:dispatch((SetUserGameVotes(a2, true, a3, "")))

                        return Promise.resolve(a1)
                    end,
                    function(a1)
                        -- Line: 105
                        -- upvalues: StatusCodes (upval), a1_2 (val), SetUserGameVotes (upval), a2 (upval), a4 (upval)
                        -- upvalues: ReasonForNotVoteable (upval), SetCurrentToastMessage (upval), ToastType (upval)
                        -- upvalues: Promise (upval), isPlayGameError (upval), SetNetworkingErrorToast (upval)
                        local v1 = a1

                        if v1 then
                            v1 = false

                            if a1.HttpError == Enum.HttpError.OK then
                                v1 = a1.StatusCode == StatusCodes.TOO_MANY_REQUESTS
                            end
                        end

                        if v1 then
                            a1_2:dispatch((SetUserGameVotes(a2, false, a4, ReasonForNotVoteable.FloodCheckThresholdMet)))

                            a1_2:dispatch(
                                (SetCurrentToastMessage({
                                    toastMessage = "Feature.Toast.VoteError.FloodCheckThresholdMet",
                                    toastType = ToastType.NetworkingError,
                                }))
                            )

                            return Promise.reject(a1)
                        end

                        if not isPlayGameError(a1) then
                            a1_2:dispatch((SetNetworkingErrorToast(a1)))
                            return Promise.reject(a1)
                        end

                        a1_2:dispatch((SetUserGameVotes(a2, false, a4, ReasonForNotVoteable.PlayGame)))

                        a1_2:dispatch(
                            (SetCurrentToastMessage({
                                toastMessage = "Feature.Toast.VoteError.PlayGame",
                                toastType = ToastType.NetworkingError,
                            }))
                        )

                        return Promise.reject(a1)
                    end
                )
            end
        )
    end,
    GetPatchingStatus = function(a1, a2) -- Line: 129; upvalues: PerformFetch (val)
        return PerformFetch.GetStatus(a1, "luaapp.gamesapi.patch-user-votes" .. a2)
    end,
}