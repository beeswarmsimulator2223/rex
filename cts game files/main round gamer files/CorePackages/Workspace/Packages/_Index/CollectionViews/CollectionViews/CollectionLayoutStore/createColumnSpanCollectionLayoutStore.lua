-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionLayoutStore.createColumnSpanCollectionLayoutStore
-- Decompile time: 2.43 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local Signals = require(Parent.Signals)
local Display = require(Parent.Display)
local CollectionItemSize = (require(CollectionViews.CollectionViewTypes)).CollectionItemSize

return function(a1, a2, a3) -- Line: 14; upvalues: Display (val), Signals (val), CollectionItemSize (val)
    local getPlatformScale = Display.GetDisplayStore(false).getPlatformScale
    local v1 = Signals.createComputed(function(a1) -- Line: 21; upvalues: a3 (val)
        return 0 < (a3(a1))
    end)
    local u15 = Signals.createComputed(function(a1_2) -- Line: 25; upvalues: a3 (val), a1 (val), a2 (val)
        local v1 = a3(a1_2)

        if v1 > 0 then
            return v1
        end

        return (a1.getContainerWidth(a1_2)) * a2(a1_2)
    end)
    local v2 = Signals.createComputed(function(a1) -- Line: 33; upvalues: u15 (val), getPlatformScale (val)
        return (u15(a1)) / getPlatformScale(a1)
    end)
    local v3 = {
        CollectionItemSize.XSmall,
        CollectionItemSize.Small,
        CollectionItemSize.Medium,
        CollectionItemSize.Large,
        CollectionItemSize.XLarge,
    }
    local u31 = {}

    for i, j in v3 do
        local u53 = a1.getItemsPerRow[j]
        u31[j] = (Signals.createComputed(function(a1) -- Line: 48; upvalues: u53 (val), a2 (val)
            return (math.max(1, (math.floor((u53(a1)) * (a2(a1)) + 1e-06))))
        end))
    end

    return {
        getContainerWidth = u15,
        getDesignSpaceContainerWidth = v2,
        getItemsPerRow = u31,
        getNumItemsForAllCategories = Signals.createComputed(function(a1) -- Line: 54; upvalues: u31 (val)
            local v1 = {}

            for i, j in u31 do
                v1[i] = (j(a1))
            end

            return v1
        end),
        getIsContainerMeasured = v1,
    }
end