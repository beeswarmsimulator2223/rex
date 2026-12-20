-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GamePass.requestRevokeGamePassOwnership
-- Decompile time: 2.39 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local HttpService = game:GetService("HttpService")
local GamePassUrlBuilder = require(script.Parent.GamePassUrlBuilder)
local u25 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 15; upvalues: HttpRequest (val); types: a1: string, a2: string, a3: table
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
})

local function isUnreadableSuccess(a1) -- Line: 22
    if type(a1) ~= "table" then
        return false
    end

    local v1 = false

    if a1.HttpError == Enum.HttpError.OK then
        v1 = a1.StatusCode == nil
    end

    return v1
end

return function(a1)
    -- Line: 30
    -- upvalues: GamePassUrlBuilder (val), u25 (val), HttpService (val), Promise (val)
    -- types: a1: string
    return (u25(
        GamePassUrlBuilder.buildRevokeOwnershipUrl(a1),
        "POST",
        {postBody = HttpService:JSONEncode({})}
    )):catch(function(a1) -- Line: 32; upvalues: Promise (upval)
        local v1

        if type(a1) == "table" then
            v1 = false

            if a1.HttpError == Enum.HttpError.OK then
                v1 = a1.StatusCode == nil
            end
        else
            v1 = false
        end

        if v1 then
            return nil
        end

        return Promise.reject(a1)
    end)
end