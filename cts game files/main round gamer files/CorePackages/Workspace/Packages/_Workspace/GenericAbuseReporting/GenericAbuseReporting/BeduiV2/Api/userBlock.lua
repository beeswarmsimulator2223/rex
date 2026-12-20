-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Api.userBlock
-- Decompile time: 1.12 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local Url = require(Parent.Http).Url

return {
    blockUser = function(a1, a2) -- Line: 8; upvalues: Url (val); types: a2: string
        return a1(("%*user-blocking-api/v1/users/%*/block-user"):format(Url.APIS_URL, a2), "POST")
    end,
    unblockUser = function(a1, a2) -- Line: 13; upvalues: Url (val); types: a2: string
        return a1(("%*user-blocking-api/v1/users/%*/unblock-user"):format(Url.APIS_URL, a2), "POST")
    end,
    isBlockedUser = function(a1, a2) -- Line: 18; upvalues: Url (val); types: a2: string
        return a1(("%*user-blocking-api/v1/users/%*/is-blocked"):format(Url.APIS_URL, a2), "GET")
    end,
}