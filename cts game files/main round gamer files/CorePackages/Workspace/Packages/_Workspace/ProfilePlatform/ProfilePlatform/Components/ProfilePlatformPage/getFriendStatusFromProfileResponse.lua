-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformPage.getFriendStatusFromProfileResponse
-- Decompile time: 0.45 ms

local viewerRelationshipUtils = require(script.Parent.viewerRelationshipUtils)
return function(a1) -- Line: 3; upvalues: viewerRelationshipUtils (val)
    return viewerRelationshipUtils.mapViewerRelationshipAndContextToAnalyticsFriendStatus(viewerRelationshipUtils.getViewerRelationshipFromProfileResponse(a1), (viewerRelationshipUtils.getContextualInformationFromProfileResponse(a1)))
end