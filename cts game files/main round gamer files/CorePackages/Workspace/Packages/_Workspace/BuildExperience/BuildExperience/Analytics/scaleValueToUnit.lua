-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.scaleValueToUnit
-- Decompile time: 0.63 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)

return function(a1, a2) -- Line: 11; upvalues: AnalyticsUnit (val); types: a1: number
    if a2 == AnalyticsUnit.Temporal then
        return a1 * 60
    end

    return a1
end