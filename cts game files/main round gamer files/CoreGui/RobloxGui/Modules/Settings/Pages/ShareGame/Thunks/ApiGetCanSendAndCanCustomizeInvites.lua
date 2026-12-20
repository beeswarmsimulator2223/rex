-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Thunks.ApiGetCanSendAndCanCustomizeInvites
-- Decompile time: 1.43 ms

local CorePackages = game:GetService("CorePackages")
local GetCanSendAndCanCustomizeInvites = (require(CorePackages.Workspace.Packages.GameInvite)).GetCanSendAndCanCustomizeInvites
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local httpRequest = require(RobloxGui.Modules.Common.httpRequest)

return function(a1, a2)
    -- Line: 12
    -- upvalues: httpRequest (val), HttpRbxApiService (val), GetCanSendAndCanCustomizeInvites (val)
    -- types: a1: string, a2: number?
    local v1, v2 = GetCanSendAndCanCustomizeInvites(httpRequest(HttpRbxApiService), a1, a2):await()

    if v1 and v2 and v2.responseBody then
        return v2.responseBody.canPrompt, v2.responseBody.canCustomize
    end

    return false, false
end