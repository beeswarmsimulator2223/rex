-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.Requests.FollowingsPostFollow
-- Decompile time: 1.17 ms

local Parent_3 = script.Parent.Parent.Parent
local Url = require(Parent_3.Http).Url
local HttpService = game:GetService("HttpService")

return function(a1, a2, a3) -- Line: 14; upvalues: Url (val), HttpService (val)
    assert(type(a2) == "string", "FollowingsPostFollow request expects userId to be a string")
    assert(type(a3) == "string", "FollowingsPostFollow request expects universeId to be a string")

    return a1(
        string.format("%s/v1/users/%s/universes/%s", Url.FOLLOWINGS_URL, a2, a3),
        "POST",
        {postBody = HttpService:JSONEncode({})}
    )
end