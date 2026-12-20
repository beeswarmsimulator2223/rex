-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.Formatters
-- Decompile time: 0.63 ms

return {
    formatRecommendationContextType = require(script.formatRecommendationContextType),
    formatPresence = require(script.formatPresence),
    createDiagMetricString = require(script.createDiagMetricString),
    repeatValue = function(a1, a2) -- Line: 1; types: a1: number, a2: number
        return table.concat(table.create(a2, (tostring(a1))), ",")
    end,
}