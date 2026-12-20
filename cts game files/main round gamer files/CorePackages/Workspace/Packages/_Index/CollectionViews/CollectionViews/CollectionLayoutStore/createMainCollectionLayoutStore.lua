-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionLayoutStore.createMainCollectionLayoutStore
-- Decompile time: 2.09 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local Display = require(Parent.Display)
local Signals = require(Parent.Signals)

require(CollectionViews.CollectionViewTypes)

local createCollectionLayoutStore = require(script.Parent.createCollectionLayoutStore)
local FFlagEnableHomePageSduiPrefetch = (require(Parent.SharedFlags)).FFlagEnableHomePageSduiPrefetch

return function()
    -- Line: 20
    -- upvalues: Display (val), Signals (val), FFlagEnableHomePageSduiPrefetch (val), createCollectionLayoutStore (val)
    local u3 = Display.GetDisplayStore(false)
    local u7, v1 = Signals.createSignal(nil)
    local v2 = Signals.createComputed(function(a1) -- Line: 25; upvalues: u7 (val), u3 (val)
        local v1 = u7(a1)

        if v1 then
            return v1
        end

        return u3.getViewportSize(a1).X
    end)
    local v3 = if not FFlagEnableHomePageSduiPrefetch then
        nil
    else
        Signals.createComputed(function(a1) -- Line: 38; upvalues: u7 (val)
            local v1 = u7(a1)
            local v2 = false

            if v1 ~= nil then
                v2 = v1 > 0
            end

            return v2
        end)
    local v4 = createCollectionLayoutStore(v2)

    return {
        getContainerWidth = v4.getContainerWidth,
        getDesignSpaceContainerWidth = v4.getDesignSpaceContainerWidth,
        getItemsPerRow = v4.getItemsPerRow,
        getNumItemsForAllCategories = v4.getNumItemsForAllCategories,
        getIsContainerMeasured = v3,
        setDefaultContentRegionWidth = v1,
    }
end