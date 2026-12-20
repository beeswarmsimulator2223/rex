-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.buildUserSeenCollectionPayload
-- Decompile time: 6.97 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local FFlagLuaAppUserSeenCollectionUnifiedFields = require(Parent.SharedFlags).FFlagLuaAppUserSeenCollectionUnifiedFields

return function(a1, a2)
    -- Line: 32
    -- upvalues: FFlagLuaAppUserSeenCollectionUnifiedFields (val)
    -- types: a1: table, a2: number
    local v1 = {}
    local v2 = {}
    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = {}
    local v8 = {}

    for i, j in a1 do
        table.insert(v1, (tostring(j.userId)))
        table.insert(v2, (tostring(j.index)))
        table.insert(v3, (tostring(j.presence)))
        table.insert(v4, (tostring(j.recommendationRank)))
        table.insert(v5, (tostring(j.friendStatus)))
        table.insert(v6, (tostring(j.recommendationContextType)))
        table.insert(v7, (tostring(j.isRecommendation)))
        table.insert(v8, (tostring(j.universeId)))
    end

    return {
        userIds = table.concat(v1, ","),
        absolutePositions = table.concat(v2, ","),
        presences = table.concat(v3, ","),
        recommendationRanks = table.concat(v4, ","),
        friendStatuses = table.concat(v5, ","),
        recommendationContextTypes = table.concat(v6, ","),
        isRecommendations = table.concat(v7, ","),
        universeIds = table.concat(v8, ","),
        tileCount = #v1,
        sessionEventCount = a2,
        contentType = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else "User",
    }
end