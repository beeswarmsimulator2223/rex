-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.shouldShowInviteFriendsInSideSheet
-- Decompile time: 0.88 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local InviteFriends = require(InExperienceSideSheet.Common.Constants).IntegrationIds.InviteFriends

return function(a1, a2, a3) -- Line: 7; upvalues: InviteFriends (val); types: a1: string, a2: boolean, a3: boolean
    local v1 = true

    if a1 == InviteFriends then
        v1 = not a2 or not a3
    end

    return v1
end