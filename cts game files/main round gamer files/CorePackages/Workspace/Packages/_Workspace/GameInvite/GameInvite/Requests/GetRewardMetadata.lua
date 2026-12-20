-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Requests.GetRewardMetadata
-- Decompile time: 2.18 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
local HttpRequest = require(Parent.HttpRequest)
local Url = require(Parent.Http).Url
local u31 = HttpRequest.config({
    requestFunction = HttpRequest.requestFunctions.RequestInternal,
    maxRetryCount = if not (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry then
        nil
    else
        game:DefineFastInt("GetRewardMetadataHttpRetryCount", 4),
})
local Promise = require(Parent.Promise)

return function() -- Line: 14; upvalues: Promise (val), Url (val), u31 (val)
    if game.GameId ~= nil and game.GameId ~= 0 then
        return u31(
            string.format(
                "%sreferral-reward-metadata/v1/get-reward-metadata?%s",
                Url.APIS_URL,
                (Url:makeQueryString({UniverseId = game.GameId}))
            ),
            "GET"
        )
    end

    return Promise.reject("GameId is nil or 0")
end