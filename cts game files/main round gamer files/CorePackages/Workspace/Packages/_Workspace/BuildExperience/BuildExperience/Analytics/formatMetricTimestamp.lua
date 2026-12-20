-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.formatMetricTimestamp
-- Decompile time: 1.18 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
require(Parent.DataHydration.CreatorAnalytics)

return function(a1, a2, a3) -- Line: 11; types: a1: string, a3: table
    local v1, v2, v3, v4
    _, v1, v2, v3, v4 = string.match(a1, "(%d+)%-(%d+)%-(%d+)T(%d+):(%d+):%d+")

    if v1 == nil then
        return a1
    end

    if a2 ~= "OneMinute" and a2 ~= "HalfHour" and a2 ~= "OneHour" then
        return (("%* %*"):format(a3[tonumber(v1)] or v1, (tonumber(v2))))
    end

    return (("%*:%*"):format(v3, v4))
end