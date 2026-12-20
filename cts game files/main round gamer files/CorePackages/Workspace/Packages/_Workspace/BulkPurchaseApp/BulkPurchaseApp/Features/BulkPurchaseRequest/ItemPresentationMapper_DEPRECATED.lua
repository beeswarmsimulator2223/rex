-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.ItemPresentationMapper_DEPRECATED
-- Decompile time: 2.44 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local Price_DEPRECATED = require(BulkPurchaseApp.Components.Price_DEPRECATED)
local ItemStatus = require(BulkPurchaseApp.Components.ItemStatus)

return {
    mapItemsToPresentation_DEPRECATED = function(a1, a2, a3) -- Line: 10; upvalues: React (val), Price_DEPRECATED (val)
        local v1 = {}

        for i, j in a1 do
            table.insert(
                v1,
                {
                    id = j.id,
                    name = j.name,
                    image = j.image,
                    endSlot = React.createElement(
                        Price_DEPRECATED,
                        {amount = j.cost, fontStyle = a2, colorStyle = a3}
                    ),
                }
            )
        end

        return v1
    end,
    mapOwnedItemsToPresentation_DEPRECATED = function(a1, a2, a3, a4) -- Line: 26; upvalues: React (val), StyledTextLabel (val)
        local v1 = {}

        for i, j in a1 do
            table.insert(
                v1,
                {
                    id = j.id,
                    name = j.name,
                    image = j.image,
                    endSlot = React.createElement(
                        StyledTextLabel,
                        {
                            fontStyle = a2,
                            colorStyle = a3,
                            textXAlignment = Enum.TextXAlignment.Right,
                            textYAlignment = Enum.TextYAlignment.Top,
                            lineHeight = a2.LineHeight,
                            size = UDim2.fromScale(1, 1),
                            text = a4.itemOwned:gsub("{.*}", (tostring(j.ownedCount))),
                        }
                    ),
                }
            )
        end

        return v1
    end,
    mapUnpurchasableItemsToPresentation_DEPRECATED = function(a1) -- Line: 47; upvalues: React (val), ItemStatus (val)
        local v1 = {}

        for i, j in a1 do
            table.insert(
                v1,
                {
                    id = j.id,
                    name = j.name,
                    image = j.image,
                    endSlot = React.createElement(
                        ItemStatus,
                        {status = j.status}
                    ),
                }
            )
        end

        return v1
    end,
}