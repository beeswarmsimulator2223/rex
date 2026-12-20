-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.PriceBoxLineLayout
-- Decompile time: 1.22 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View

return function(a1) -- Line: 13; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {tag = "row align-y-center gap-large size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Start = React.createElement(
                View,
                {LayoutOrder = 1, tag = "fill auto-y"},
                {Content = a1.startSlot}
            ),
            End = React.createElement(
                View,
                {LayoutOrder = 2, tag = "auto-xy"},
                {Content = a1.endSlot}
            ),
        }
    )
end