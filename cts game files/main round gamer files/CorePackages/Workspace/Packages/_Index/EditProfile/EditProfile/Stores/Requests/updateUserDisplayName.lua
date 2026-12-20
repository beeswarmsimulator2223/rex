-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Stores.Requests.updateUserDisplayName
-- Decompile time: 1.76 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local HttpService = game:GetService("HttpService")
local Url = Http.Url
local Enums = require(EditProfile.Common.Enums)
local u28 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 16; upvalues: HttpRequest (val); types: a1: string
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
})

return function(a1, a2)
    -- Line: 21
    -- upvalues: Url (val), u28 (val), Enums (val), HttpService (val), Promise (val)
    -- types: a1: string, a2: string
    return ((u28(
        string.format("%s/users/%s/display-names", Url.USERS_URL, a1),
        Enums.RequestMethods.PATCH,
        {postBody = HttpService:JSONEncode({newDisplayName = a2})}
    )):andThen(function(a1) -- Line: 29; upvalues: a2 (val)
        return a1.responseBody and a1.responseBody.displayName or a2
    end)):catch(function(a1) -- Line: 32; upvalues: HttpService (upval), Promise (upval)
        if not a1 then
            return Promise.reject(a1)
        end

        local v1 = {statusCode = a1.StatusCode, errors = {}}

        if a1.Body then
            local success, err = pcall(function() -- Line: 39; upvalues: HttpService (upval), a1 (val)
                return HttpService:JSONDecode(a1.Body)
            end)

            if success and err and err.errors then
                v1.errors = err.errors
            end
        end

        return Promise.reject(v1)
    end)
end