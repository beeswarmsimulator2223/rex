-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.GameVotes.FetchGameVotes
-- Decompile time: 3.10 ms

local GameVotesRodux = script:FindFirstAncestor("GameVotesRodux")
local Parent = GameVotesRodux.Parent
local Promise = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local Logging = require(Parent.AppCommonLib).Logging
local SetNetworkingErrorToast = require(Parent.RobloxAppToastsRodux).Thunks.SetNetworkingErrorToast
local SetGameVotes = require(GameVotesRodux.GameVotes.SetGameVotes)
local GetGameVotes = require(GameVotesRodux.GameVotes.GetGameVotes)
local v1 = {}

local function fetchKeymapper(a1) -- Line: 12
    return "luaapp.gamesapi.game-votes" .. a1
end

function v1.Fetch(a1, a2)
    -- Line: 16
    -- upvalues: PerformFetch (val), GetGameVotes (val), SetGameVotes (val), Promise (val), Logging (val)
    -- upvalues: SetNetworkingErrorToast (val)
    local v1 = string.format("FetchGameVotes thunk expects universeId to be a string, was %s", (type(a2)))
    assert(type(a2) == "string", v1)

    return PerformFetch.Single(
        "luaapp.gamesapi.game-votes" .. a2,
        function(a1_2)
            -- Line: 22
            -- upvalues: GetGameVotes (upval), a1 (val), a2 (val), SetGameVotes (upval), Promise (upval)
            -- upvalues: Logging (upval), SetNetworkingErrorToast (upval)
            return (GetGameVotes(a1, a2)):andThen(
                function(a1)
                    -- Line: 23
                    -- upvalues: a1_2 (val), SetGameVotes (upval), a2 (upval), Promise (upval), Logging (upval)
                    local responseBody = a1.responseBody

                    if responseBody ~= nil
                        and responseBody.upVotes ~= nil
                        and responseBody.downVotes ~= nil then
                        local v1 = SetGameVotes
                        local upVotes = if not (responseBody.upVotes < 0) then
                            responseBody.upVotes
                        else
                            0
                        local downVotes = if not (responseBody.downVotes < 0) then
                            responseBody.downVotes
                        else
                            0
                        v1 = v1(a2, upVotes, downVotes)

                        a1_2:dispatch(v1)

                        return Promise.resolve(a1)
                    end

                    Logging.warn("Response from GetGameVotes is malformed!")

                    return Promise.reject({HttpError = Enum.HttpError.OK})
                end,
                function(a1) -- Line: 39; upvalues: a1_2 (val), SetNetworkingErrorToast (upval), Promise (upval)
                    a1_2:dispatch((SetNetworkingErrorToast(a1)))
                    return Promise.reject(a1)
                end
            )
        end
    )
end

function v1.GetFetchingStatus(a1, a2) -- Line: 46; upvalues: PerformFetch (val)
    return PerformFetch.GetStatus(a1, "luaapp.gamesapi.game-votes" .. a2)
end

return v1