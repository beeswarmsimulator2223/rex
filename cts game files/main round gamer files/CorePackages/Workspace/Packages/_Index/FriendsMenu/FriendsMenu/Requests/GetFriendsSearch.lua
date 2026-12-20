-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Requests.GetFriendsSearch
-- Decompile time: 1.33 ms

local Parent = (script:FindFirstAncestor("FriendsMenu")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2, a3, a4, a5)
    -- Line: 6
    -- upvalues: Url (val)
    -- types: a2: string, a3: string, a4: number?, a5: string?
    return a1(
        string.format(
            "%s/users/%s/friends/search?%s",
            Url.FRIEND_URL,
            a2,
            (Url:makeQueryString({query = a3, cursor = a5, limit = a4}))
        ),
        "GET"
    )
end