-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.isInAppFeedbackAbuseReportEnabled
-- Decompile time: 0.54 ms

local Parent = (script:FindFirstAncestor("BugReporting")).Parent
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies

return function() -- Line: 6; upvalues: getAppFeaturePolicies (val)
    return getAppFeaturePolicies().getEnableInAppFeedbackAbuseReport()
end