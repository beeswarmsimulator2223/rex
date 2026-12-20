-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.Requests.GetUserVoteCount
-- Decompile time: 0.91 ms

local Parent = (script:FindFirstAncestor("Achievements")).Parent
local Url = require(Parent.Http).Url

return function(a1) -- Line: 18; upvalues: Url (val)
    return a1(string.format("%svoting-api/user/get-vote-count?targetType=Place", Url.APIS_URL), "GET")
end