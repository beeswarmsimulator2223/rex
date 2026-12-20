-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.Formatters.createDiagMetricString
-- Decompile time: 2.10 ms

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local Parent = SocialLuaAnalytics.Parent
local Cryo = require(Parent.Cryo)
local EventTypes = require(SocialLuaAnalytics.Analytics.Enums).EventTypes

return function(a1, a2) -- Line: 16; upvalues: EventTypes (val), Cryo (val); types: a1: string?, a2: table?
    local LoadingTime = a1 or EventTypes.LoadingTime
    local v1 = a2 or {}
    local concat = table.concat
    local values = Cryo.Dictionary.values
    local v2 = {}
    local fetch = v1.fetch
    local v3 = if not v1.nextPage then nil else "nextPage"
    v2[1] = LoadingTime
    v2[2] = fetch
    v2[3] = v3
    v2[4] = v1.status

    return concat(values(v2), "_")
end