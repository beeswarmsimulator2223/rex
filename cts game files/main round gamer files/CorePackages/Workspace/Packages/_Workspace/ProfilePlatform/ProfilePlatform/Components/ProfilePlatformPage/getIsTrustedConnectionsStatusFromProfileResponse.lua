-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformPage.getIsTrustedConnectionsStatusFromProfileResponse
-- Decompile time: 2.02 ms

local viewerRelationshipUtils = require(script.Parent.viewerRelationshipUtils)
return function(a1) -- Line: 3; upvalues: viewerRelationshipUtils (val)
    local v1 = viewerRelationshipUtils.getViewerRelationshipFromProfileResponse(a1)

    if v1 then
        return viewerRelationshipUtils.isViewerTrustedFriendsFromViewerRelationship(v1)
    end

    return false
end