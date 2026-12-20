-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.roundToDecimals
-- Decompile time: 0.30 ms

return function(a1, a2) -- Line: 1; types: a1: number, a2: number
    local v1 = 10 ^ a2
    return math.floor(a1 * v1 + 0.5) / v1
end