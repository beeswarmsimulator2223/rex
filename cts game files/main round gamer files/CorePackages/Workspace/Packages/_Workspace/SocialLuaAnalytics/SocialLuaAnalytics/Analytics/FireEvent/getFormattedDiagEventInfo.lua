-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.getFormattedDiagEventInfo
-- Decompile time: 1.69 ms

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local DiagEventTypes = require(SocialLuaAnalytics.Analytics.Enums).DiagEventTypes

require(script.Parent.Parent.Types)

local function formatValue(a1, a2) -- Line: 7
    if type(a1) == "function" then
        return (a1(a2))
    end

    return a1
end

return function() -- Line: 11; upvalues: DiagEventTypes (val)
    return function(a1, a2) -- Line: 12; upvalues: DiagEventTypes (upval)
        local v1
        local name = a1.name
        local v2 = if type(name) ~= "function" then name else name(a2)
        local type_2 = a1.type or DiagEventTypes.Counter

        if type_2 ~= DiagEventTypes.Stats then
            local count = a1.count
            v1 = (if type(count) ~= "function" then count else count(a2)) or 1
        else
            local stats = a1.stats
            v1 = (if type(stats) ~= "function" then stats else stats(a2)) or 0
        end

        return {
            type = type_2,
            name = v2,
            value = v1,
            platformSpecificity = a1.platformSpecificity,
        }
    end
end