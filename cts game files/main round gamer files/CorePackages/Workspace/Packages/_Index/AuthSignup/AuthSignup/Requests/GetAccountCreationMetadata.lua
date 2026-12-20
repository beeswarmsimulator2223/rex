-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Requests.GetAccountCreationMetadata
-- Decompile time: 0.40 ms

local Parent = (script:FindFirstAncestor("AuthSignup")).Parent
local Url = require(Parent.Http).Url

return function(a1) -- Line: 5; upvalues: Url (val)
    return a1(
        string.format("%sv1/account-creation/metadata", Url.AUTH_URL),
        "GET",
        {maxRetryCount = 0}
    )
end