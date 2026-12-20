-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.GetAuthMetaData
-- Decompile time: 0.42 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local Url = require(Parent.Http).Url

return function(a1) -- Line: 16; upvalues: Url (val)
    return a1(string.format("%sv2/metadata", Url.AUTH_URL), "GET")
end