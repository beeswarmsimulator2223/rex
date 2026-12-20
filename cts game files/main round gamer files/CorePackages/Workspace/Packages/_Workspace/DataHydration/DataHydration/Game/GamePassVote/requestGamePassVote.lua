-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GamePassVote.requestGamePassVote
-- Decompile time: 3.48 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local HttpService = game:GetService("HttpService")
local u28 = (require(Parent.UrlBuilder)).UrlBuilder.new({path = "voting-api/vote/game-pass/{gamePassId}", base = Http.Url.APIS_URL})
local u32 = HttpRequest.config({
    maxRetryCount = 0,
    requestFunction = function(a1, a2, a3) -- Line: 21; upvalues: HttpRequest (val); types: a1: string, a2: string, a3: table
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
})

return function(a1, a2)
    -- Line: 38
    -- upvalues: u28 (val), u32 (val), HttpService (val), Promise (val)
    -- types: a1: string, a2: boolean?
    local v1 = u28({gamePassId = a1})

    if a2 ~= nil then
        v1 = ("%*?vote=%*"):format(v1, (tostring(a2)))
    end

    return (u32(
        v1,
        "POST",
        {postBody = HttpService:JSONEncode({})}
    )):andThen(function(a1) -- Line: 44; upvalues: Promise (upval)
        local responseBody = a1 and a1.responseBody

        if type(responseBody) == "table" and responseBody.success == false then
            return Promise.reject({refused = true, reasonForNotVoteable = responseBody.modalType})
        end

        local model = if type(responseBody) ~= "table" then
            nil
        else
            if responseBody.success ~= true then nil else responseBody.model
        local v1 = if type(model) ~= "table" then nil else tonumber(model.upVotes)
        local v2 = if type(model) ~= "table" then nil else tonumber(model.downVotes)

        if v1 ~= nil and v2 ~= nil then
            return {upVotes = v1, downVotes = v2}
        end

        return Promise.reject({})
    end)
end