-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionLayoutStore.createCollectionLayoutStore
-- Decompile time: 3.33 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local Signals = require(Parent.Signals)
local Display = require(Parent.Display)
local CollectionItemSize = (require(CollectionViews.CollectionViewTypes)).CollectionItemSize
local CollectionBreakpointConfig = require(script.Parent.CollectionBreakpointConfig)
local resolveBreakpoint = CollectionBreakpointConfig.resolveBreakpoint
local getItemsPerRow = CollectionBreakpointConfig.getItemsPerRow

return function(a1, a2)
    -- Line: 24
    -- upvalues: Display (val), Signals (val), resolveBreakpoint (val), CollectionItemSize (val), getItemsPerRow (val)
    local getPlatformScale = Display.GetDisplayStore(false).getPlatformScale
    local v1 = Signals.createComputed(function(a1_2) -- Line: 30; upvalues: a1 (val)
        return 0 < (a1(a1_2))
    end)
    local u15 = if not a2 then
        a1
    else
        Signals.createComputed(function(a1_2) -- Line: 35; upvalues: a1 (val), a2 (val)
            local v1 = a1(a1_2)

            if v1 > 0 then
                return v1
            end

            return a2.getContainerWidth(a1_2)
        end)
    local u21 = Signals.createComputed(function(a1) -- Line: 44; upvalues: u15 (val), getPlatformScale (val)
        return (u15(a1)) / getPlatformScale(a1)
    end)
    local u25 = Signals.createComputed(function(a1) -- Line: 48; upvalues: resolveBreakpoint (upval), u21 (val)
        return resolveBreakpoint(u21(a1))
    end)
    local v2 = {
        CollectionItemSize.XSmall,
        CollectionItemSize.Small,
        CollectionItemSize.Medium,
        CollectionItemSize.Large,
        CollectionItemSize.XLarge,
    }
    local u37 = {}

    for i, j in v2 do
        u37[j] = (Signals.createComputed(function(a1) -- Line: 62; upvalues: getItemsPerRow (upval), u25 (val), j (val)
            return getItemsPerRow(u25(a1), j)
        end))
    end

    return {
        getContainerWidth = u15,
        getDesignSpaceContainerWidth = u21,
        getItemsPerRow = u37,
        getNumItemsForAllCategories = Signals.createComputed(function(a1) -- Line: 68; upvalues: u37 (val)
            local v1 = {}

            for i, j in u37 do
                v1[i] = (j(a1))
            end

            return v1
        end),
        getIsContainerMeasured = v1,
    }
end