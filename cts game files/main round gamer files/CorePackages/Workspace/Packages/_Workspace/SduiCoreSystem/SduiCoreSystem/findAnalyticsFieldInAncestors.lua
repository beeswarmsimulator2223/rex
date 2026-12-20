-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.findAnalyticsFieldInAncestors
-- Decompile time: 1.78 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
require(SduiCoreSystem.SduiBuilderTypes)

return function(a1, a2, a3) -- Line: 9; types: a1: string
    if not a2 then
        return nil
    end

    assert(a2, "analyticsContext must exist")

    if a2.analyticsData and a2.analyticsData[a1] ~= nil then
        return a2.analyticsData[a1]
    end

    if a2.ancestorAnalyticsData and a2.ancestorAnalyticsData[a1] ~= nil then
        return a2.ancestorAnalyticsData[a1]
    end

    if a3 ~= nil then
        return a3
    end

    return nil
end