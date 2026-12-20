-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.PostGetUserByUsername
-- Decompile time: 1.41 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")
local Url = (require(Parent.Http)).Url

require(Parent.Http)

local u25 = (require(Parent.UrlBuilder)).UrlBuilder.new({path = "usernames/users", base = Url.USERS_URL})

return function(a1, a2, a3) -- Line: 40; upvalues: u25 (val), HttpService (val); types: a2: string, a3: boolean?
    return a1(
        u25(),
        "POST",
        {
            postBody = HttpService:JSONEncode({usernames = {a2}, excludeBannedUsers = a3 or false}),
        }
    )
end