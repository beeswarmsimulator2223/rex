-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.staticParts
-- Decompile time: 0.70 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
require(ViewRecycler.Core.Layout.LayoutRuntime)
require(ViewRecycler.Core.Types)

return {
    expandItemRange = function(a1, a2, a3, a4) -- Line: 9; types: a2: number, a3: number, a4: number
        return {
            firstIndex = math.max(1, a1.firstIndex - a2),
            lastIndex = math.min(a4, a1.lastIndex + a3),
        }
    end,
    updateItemMeasurementNoop = function(a1) -- Line: 21
        return {accepted = false, geometryChanged = false}
    end,
    requiresItemMeasurementFalse = function() -- Line: 28
        return false
    end,
    geometryUnchanged = function() -- Line: 32
        return false
    end,
    noop = function() -- Line: 36
    end,
}