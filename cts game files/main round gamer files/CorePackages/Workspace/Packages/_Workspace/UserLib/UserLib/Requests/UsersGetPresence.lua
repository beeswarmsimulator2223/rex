-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Requests.UsersGetPresence
-- Decompile time: 2.78 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("UserLib")).Parent
local Url = (require(Parent.Http)).Url

return function(a1, a2) -- Line: 9; upvalues: HttpService (val), Url (val)
    local v1
    local v2 = {}

    for k, v in pairs(a2) do
        v1 = tonumber(v)

        if v1 then
            table.insert(v2, v1)
        end
    end

    return a1(
        string.format("%s/presence/users", Url.PRESENCE_URL),
        "POST",
        {postBody = HttpService:JSONEncode({userIds = v2})}
    )
end