-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Stores.Requests.validateUserDisplayName
-- Decompile time: 2.57 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local Enums = require(EditProfile.Common.Enums)
local HttpService = game:GetService("HttpService")
local Url = Http.Url
local u28 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 15; upvalues: HttpRequest (val); types: a1: string
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
})

return function(a1, a2)
    -- Line: 20
    -- upvalues: Url (val), HttpService (val), u28 (val), Enums (val), Promise (val)
    -- types: a1: string, a2: string
    return ((u28(string.format("%s?displayName=%s", string.format("%s/users/%s/display-names/validate", Url.USERS_URL, a1), HttpService:UrlEncode(a2)), Enums.RequestMethods.GET)):andThen(function(a1)
        -- Line: 25
        return a1.responseBody or {}
    end)):catch(function(a1) -- Line: 28; upvalues: HttpService (upval), Promise (upval)
        if not a1 then
            return Promise.reject(a1)
        end

        local v1 = {statusCode = a1.StatusCode, errors = {}}

        if a1.Body then
            local success, err = pcall(function() -- Line: 35; upvalues: HttpService (upval), a1 (val)
                return HttpService:JSONDecode(a1.Body)
            end)

            if success and err and err.errors then
                v1.errors = err.errors
            end
        end

        return Promise.reject(v1)
    end)
end