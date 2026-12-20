-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Stores.Requests.updateUserDescription
-- Decompile time: 1.56 ms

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

return function(a1)
    -- Line: 20
    -- upvalues: Url (val), u28 (val), Enums (val), HttpService (val), Promise (val)
    -- types: a1: string
    return ((u28(
        string.format("%s/description", Url.USERS_URL),
        Enums.RequestMethods.POST,
        {postBody = HttpService:JSONEncode({description = a1})}
    )):andThen(function(a1_2) -- Line: 28; upvalues: a1 (val)
        return a1_2.responseBody and a1_2.responseBody.description or a1
    end)):catch(function(a1) -- Line: 31; upvalues: HttpService (upval), Promise (upval)
        if not a1 then
            return Promise.reject(a1)
        end

        local v1 = {statusCode = a1.StatusCode, errors = {}}

        if a1.Body then
            local success, err = pcall(function() -- Line: 38; upvalues: HttpService (upval), a1 (val)
                return HttpService:JSONDecode(a1.Body)
            end)

            if success and err and err.errors then
                v1.errors = err.errors
            end
        end

        return Promise.reject(v1)
    end)
end