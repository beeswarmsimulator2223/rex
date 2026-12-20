-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.NetworkRequests.getAccount
-- Decompile time: 0.70 ms

local Parent = (script:FindFirstAncestor("BulkPurchaseApp")).Parent
local Http = require(Parent.Http)

return function(a1) -- Line: 5; upvalues: Http (val)
    return a1(("%s/users/authenticated/app-launch-info"):format(Http.Url.USERS_URL), "GET")
end