-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Analytics.beginCreationFlow
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local Analytics = require(Parent.MomentsCommon).Analytics
local FunnelEventNames = Analytics.FunnelEventNames

return function(a1) -- Line: 10; upvalues: Analytics (val), FunnelEventNames (val); types: a1: string
    local v1 = Analytics.SessionManager.startSession(FunnelEventNames.FunnelTypes.CreationFlow)
    Analytics.fireFunnelAnalyticsEvent(
        FunnelEventNames.FunnelTypes.CreationFlow,
        FunnelEventNames.CreationFlowSteps.CreateIntent,
        v1,
        {source = a1}
    )

    Analytics.fireAnalyticsEvent(
        Analytics.EventNames.MomentCreationStarted,
        {source = a1, creationSessionId = v1}
    )
end