-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.GetUserAppLaunchInfo
-- Decompile time: 0.42 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local Url = require(Parent.Http).Url

return function(a1) -- Line: 13; upvalues: Url (val)
    return a1(
        string.format("%s/users/authenticated/app-launch-info", Url.USERS_URL),
        "GET",
        {maxRetryCount = 0}
    )
end