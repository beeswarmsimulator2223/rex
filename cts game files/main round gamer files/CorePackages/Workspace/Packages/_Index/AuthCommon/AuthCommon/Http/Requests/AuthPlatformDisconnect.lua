-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.AuthPlatformDisconnect
-- Decompile time: 0.70 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent

require(Parent.Http)

local getSingleSignOnUrls = require(AuthCommon.Utils.getSingleSignOnUrls)
local ConsoleAuthRequestWrapper = require(Parent.Http).Utils.ConsoleAuthRequestWrapper
local Promise = require(Parent.Promise)

return function(a1) -- Line: 9; upvalues: getSingleSignOnUrls (val), ConsoleAuthRequestWrapper (val), Promise (val)
    local disconnect = getSingleSignOnUrls().disconnect

    if disconnect then
        return ConsoleAuthRequestWrapper(
            a1,
            disconnect(),
            "POST",
            {postBody = "", maxRetryCount = 0}
        )
    end

    return Promise.reject({})
end