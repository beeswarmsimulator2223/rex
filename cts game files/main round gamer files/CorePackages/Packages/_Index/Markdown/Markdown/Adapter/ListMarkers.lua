-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.ListMarkers
-- Decompile time: 1.25 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
require(Parent.CommonMark)

return {
    startNumber = function(a1) -- Line: 13
        if a1.kind ~= "OrderedList" then
            return nil
        end

        return a1.markerStartNumber or 1
    end,
    bulletPrefix = function(a1) -- Line: 22
        if (if a1.kind ~= "BulletList" then nil else a1.marker) == "*" then
            return "* "
        end

        return "- "
    end,
    orderedPrefix = function(a1) -- Line: 29; types: a1: number
        return (tostring(a1))
    end,
}