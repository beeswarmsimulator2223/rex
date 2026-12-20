-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.getPeekViewOpenHeightByProfileType
-- Decompile time: 1.66 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Constants = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)

return function(a1) -- Line: 5; upvalues: Enums (val), Constants (val)
    if a1 == Enums.ProfileTypes.Community then
        return Constants.COMMUNITY_PEEK_VIEW_OPEN_HEIGHT
    end

    return Constants.USER_PEEK_VIEW_OPEN_HEIGHT
end