-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Store.UnifiedSelectionListStore
-- Decompile time: 1.97 ms

local UnifiedEventLogConstants = require(script.Parent.Parent.UnifiedEventLogConstants)
local u6 = {}

return {
    addToSelectionList = function(a1) -- Line: 8; upvalues: u6 (ref); types: a1: table
        table.insert(u6, a1)
    end,
    removeFromSelectionList = function(a1) -- Line: 12; upvalues: UnifiedEventLogConstants (val), u6 (ref); types: a1: table
        local v1 = UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemId"
        local v2 = UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemType"

        for i, j in u6 do
            if j[v1] == a1[v1] and j[v2] == a1[v2] then
                table.remove(u6, i)
                return
            end
        end
    end,
    getSelectionList = function() -- Line: 24; upvalues: u6 (ref)
        return u6
    end,
    clearSelectionList = function() -- Line: 28; upvalues: u6 (ref)
        u6 = {}
    end,
}