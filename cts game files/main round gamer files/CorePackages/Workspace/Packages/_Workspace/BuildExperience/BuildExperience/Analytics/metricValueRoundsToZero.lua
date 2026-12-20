-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.metricValueRoundsToZero
-- Decompile time: 2.58 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Analytics.AnalyticsUnit)

local formatStatNumber = require(BuildExperience.Analytics.formatStatNumber)

return function(a1, a2, a3, a4) -- Line: 12; upvalues: formatStatNumber (val); types: a1: number, a4: string
    return (formatStatNumber(math.abs(a1), a2, a3, a4))
        == formatStatNumber(0, a2, a3, a4)
end