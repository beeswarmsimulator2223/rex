-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useSessionSeenImpressionFilter
-- Decompile time: 0.91 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local SeenImpressionsStore = require(Parent.AvatarExperienceAnalytics).Store.SeenImpressionsStore
local Category = SeenImpressionsStore.Category

return function(a1)
    -- Line: 33
    -- upvalues: React (val), SeenImpressionsStore (val), Category (val)
    -- types: a1: string
    return React.useCallback(
        function(a1_2)
            -- Line: 34
            -- upvalues: a1 (val), SeenImpressionsStore (upval), Category (upval)
            -- types: a1_2: number
            local v1 = "CatalogSort_" .. a1 .. "_" .. a1_2

            if SeenImpressionsStore.hasSeen(Category.WidgetItems, v1) then
                return false
            end

            SeenImpressionsStore.markSeen(Category.WidgetItems, v1)

            return true
        end,
        {a1}
    )
end