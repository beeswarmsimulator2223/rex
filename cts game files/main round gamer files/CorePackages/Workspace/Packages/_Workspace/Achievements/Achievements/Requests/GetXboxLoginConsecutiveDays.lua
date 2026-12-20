-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.Requests.GetXboxLoginConsecutiveDays
-- Decompile time: 0.60 ms

local Parent = (script:FindFirstAncestor("Achievements")).Parent
local Url = require(Parent.Http).Url

return function(a1) -- Line: 18; upvalues: Url (val)
    return a1(string.format("%sv1/xbox/get-login-consecutive-days", Url.AUTH_URL), "GET")
end