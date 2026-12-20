-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Store.SeenImpressionsStore
-- Decompile time: 1.85 ms

local u1 = {}

local function getOrCreateCategory(a1) -- Line: 20; upvalues: u1 (val); types: a1: string
    if not u1[a1] then
        u1[a1] = {}
    end

    return u1[a1]
end

return {
    Category = {WidgetItems = "WidgetItems", UnifiedImpressions = "UnifiedImpressions"},
    hasSeen = function(a1, a2) -- Line: 27; upvalues: u1 (val); types: a1: string, a2: string
        local v1 = u1[a1]
        local v2 = false

        if v1 ~= nil then
            v2 = v1[a2] == true
        end

        return v2
    end,
    markSeen = function(a1, a2) -- Line: 32; upvalues: u1 (val); types: a1: string, a2: string
        if not u1[a1] then
            u1[a1] = {}
        end

        local v1 = u1[a1]
        v1[a2] = true
    end,
    clearCategory = function(a1) -- Line: 36; upvalues: u1 (val); types: a1: string
        u1[a1] = nil
    end,
    clear = function() -- Line: 40; upvalues: u1 (val)
        table.clear(u1)
    end,
}