-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useCurrentProfileFriendStatus
-- Decompile time: 1.11 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Enums = require(ProfilePlatform.Common.Enums)
local viewerRelationshipUtils = require(ProfilePlatform.Components.ProfilePlatformPage.viewerRelationshipUtils)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)

return function() -- Line: 8; upvalues: useProfileJsonComponent (val), Enums (val), viewerRelationshipUtils (val)
    local v1 = useProfileJsonComponent(Enums.Components.UserProfileHeader) or {}
    return viewerRelationshipUtils.mapViewerRelationshipAndContextToAnalyticsFriendStatus(v1.viewerRelationship, v1.contextualInformation)
end