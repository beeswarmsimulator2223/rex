-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.shouldSampleHundredthsPercent
-- Decompile time: 0.49 ms

return function(a1) -- Line: 3; types: a1: number
    if a1 <= 0 then
        return false
    end

    if a1 >= 10000 then
        return true
    end

    return math.random(1, 10000) <= a1
end