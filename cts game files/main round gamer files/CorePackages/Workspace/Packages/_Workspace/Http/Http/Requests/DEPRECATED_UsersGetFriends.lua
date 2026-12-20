-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Requests.DEPRECATED_UsersGetFriends
-- Decompile time: 0.59 ms

local Url = require(script.Parent.Parent.Url)
return function(a1, a2, a3) -- Line: 5; upvalues: Url (val)
    return a1(
        string.format(
            "%s/users/%s/friends?%s",
            Url.FRIEND_URL,
            a2,
            (Url:makeQueryString({userSort = a3}))
        ),
        "GET"
    )
end