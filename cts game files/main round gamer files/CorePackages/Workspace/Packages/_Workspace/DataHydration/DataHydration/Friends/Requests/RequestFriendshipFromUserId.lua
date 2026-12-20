-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Requests.RequestFriendshipFromUserId
-- Decompile time: 2.17 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local Friends = DataHydration.Friends
local myHttpRequest = require(Friends.Networking.myHttpRequest)

return function(a1, a2, a3)
    -- Line: 22
    -- upvalues: myHttpRequest (val), Url (val), HttpService (val)
    -- types: a2: string?
    return (((if not a3 then myHttpRequest else a3)(
        string.format("%s/users/%s/request-friendship", Url.FRIEND_URL, (tostring(a1))),
        "POST",
        {postBody = HttpService:JSONEncode({friendshipOriginSourceType = a2})}
    )):andThen(function() -- Line: 29
        return nil
    end)):catch(function(a1) -- Line: 32; upvalues: HttpService (upval)
        local StatusCode = if type(a1) ~= "table" then nil else a1.StatusCode
        local code = nil
        local Body = if type(a1) ~= "table" then nil else a1.Body

        if type(Body) == "string" then
            local v1 = HttpService
            local success, err = pcall(HttpService.JSONDecode, v1, Body)

            if success and type(err) == "table" then
                local errors = err.errors

                if type(errors) == "table" and errors[1] then
                    code = errors[1].code
                end
            end
        end

        error({statusCode = StatusCode, firstErrorCode = code})
    end)
end