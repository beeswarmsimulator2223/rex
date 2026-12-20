-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Requests.respondToFriendRequest
-- Decompile time: 2.14 ms

local Parent = script:FindFirstAncestor("ToastNotification").Parent
local HttpService = game:GetService("HttpService")
local HttpRequest = require(Parent.HttpRequest)
local Url = (require(Parent.Http)).Url

return function(a1, a2) -- Line: 9; upvalues: HttpRequest (val), Url (val), HttpService (val); types: a2: boolean
    return HttpRequest.config({maxRetryCount = 0, requestFunction = HttpRequest.requestFunctions.HttpRbxApi})(
        string.format("%s/users/%s/%s-friend-request", Url.FRIEND_URL, tostring(a1), if not a2 then "decline" else "accept"),
        "POST",
        {postBody = HttpService:JSONEncode({})}
    )
end