-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.ItemList_DEPRECATED
-- Decompile time: 1.03 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local Item = require(script.Parent.Item)

return function(a1) -- Line: 21; upvalues: useDesignTokens (val), React (val), Item (val); types: a1: table
    local v1 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                Padding = UDim.new(0, (useDesignTokens()).Size.Size_300),
            }
        ),
    }

    for i, j in a1.items do
        v1[j.id] = (React.createElement(
            Item,
            {
                name = j.name,
                image = j.image,
                endSlot = j.endSlot,
                LayoutOrder = i,
            }
        ))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        v1
    )
end