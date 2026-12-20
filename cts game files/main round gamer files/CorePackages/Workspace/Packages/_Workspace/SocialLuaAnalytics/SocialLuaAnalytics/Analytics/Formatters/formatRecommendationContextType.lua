-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.Formatters.formatRecommendationContextType
-- Decompile time: 2.59 ms

local Parent_3 = script.Parent.Parent.Parent
local RecommendationContextTypes = require(Parent_3.Analytics.Enums).RecommendationContextTypes

return function(a1) -- Line: 5; upvalues: RecommendationContextTypes (val)
    if a1 == nil then
        return nil
    end

    local v1 = RecommendationContextTypes[if type(a1) ~= "string" then a1.rawValue() else a1]

    if v1 then
        return (v1.rawValue())
    end

    return nil
end