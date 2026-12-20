-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Http
-- Decompile time: 0.40 ms

local Parent = (script:FindFirstAncestor("InterventionShared")).Parent
return {
    GetModerationDetail = require(Parent.UniversalFeatureRestrictions.GetModerationDetail),
    PostDismissIntervention = require(script.PostDismissIntervention),
}