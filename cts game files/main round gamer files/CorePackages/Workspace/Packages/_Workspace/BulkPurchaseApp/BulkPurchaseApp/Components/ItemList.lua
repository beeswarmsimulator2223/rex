-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.ItemList
-- Decompile time: 2.33 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local CatalogRowItemCard = (require(Parent.AvatarExperienceCommon)).Components.CatalogItemCard.CatalogRowItemCard

return function(a1) -- Line: 17; upvalues: useTokens (val), React (val), CatalogRowItemCard (val); types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                Padding = UDim.new(0, v2.Gap.Medium),
            }
        ),
    }
    local Size_1200 = v2.Size.Size_1200

    for i, j in a1.items do
        v1 = {
            LayoutOrder = i,
            title = j.title,
            presentationSlot = j.presentationSlot,
            priceLineContent = j.priceLineContent,
            headerSize = UDim2.fromOffset(Size_1200, Size_1200),
            footerSize = UDim2.new(1, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
        }
        v3[j.id] = (React.createElement(CatalogRowItemCard, v1))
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
        v3
    )
end