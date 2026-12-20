-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Networking.myHttpRequest
-- Decompile time: 1.51 ms

local Parent = (script:FindFirstAncestor("UserSearch")).Parent
local httpRequest = require(Parent.LuaSocialLibrariesDeps).httpRequest
local v1 = game:DefineFastInt("UserSearchHttpRetryCount", 3)
local u21 = game:DefineFastFlag("MigrateUserSearchHttpRequestToRequestInternal", false)

return (httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 10; upvalues: u21 (val), httpRequest (val)
        if u21 then
            return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end

        return httpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    maxRetryCount = v1,
}))