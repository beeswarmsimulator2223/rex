-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.ItemPresentationMapper
-- Decompile time: 5.99 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)

require(Parent.Style)

local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
require(Parent.AvatarExperienceCommon)

local ItemStatusToItemStatusKey = require(BulkPurchaseApp.Enums.ItemStatusToItemStatusKey)
local FFlagBulkPurchaseEnablePurchaseOptions = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseEnablePurchaseOptions)

require(script.Parent.BulkPurchaseRequestItem)
require(script.Parent.BulkPurchaseRequestOwnedItem)
require(script.Parent.BulkPurchaseRequestUnpurchasableItem)

local function toCardPropsWithId(a1, a2) -- Line: 37; types: a2: string
    local v1 = table.clone(a1)
    v1.id = a2

    return v1
end

return {
    mapItemsToRowPresentation = function(a1, a2)
        -- Line: 45
        -- upvalues: FFlagBulkPurchaseEnablePurchaseOptions (val), React (val), ItemCardThumbnail (val)
        -- types: a1: table, a2: table?
        local id, timedOptionDays, v1, v2, v3, v4, v5
        local v6 = {}
        local v7 = nil
        local v8 = nil

        for i, j in a1, v7, v8 do
            v4 = {{type = "price", price = j.cost}}

            if j.originalPrice then
                table.insert(
                    v4,
                    {type = "price", strikethrough = true, price = j.originalPrice}
                )
            end

            if FFlagBulkPurchaseEnablePurchaseOptions
                and v1
                and j.timedOptionDays
                and 0 < j.timedOptionDays then
                timedOptionDays = j.timedOptionDays
                v3 = {num = tostring(timedOptionDays)}

                table.insert(
                    v4,
                    {
                        type = "badge",
                        text = v1:Format(if timedOptionDays ~= 1 then "Feature.Durables.ItemDetails.WearTimeOptions.Button.XDays" else "Feature.Durables.ItemDetails.WearTimeOptions.Button.XDay", v3),
                    }
                )
            end

            v5 = {
                presentationSlot = React.createElement(
                    ItemCardThumbnail,
                    {url = j.image}
                ),
                title = j.name,
                priceLineContent = v4,
            }
            id = j.id
            v2 = table.clone(v5)
            v2.id = id

            table.insert(v6, v2)
        end

        return v6
    end,
    mapOwnedItemsToRowPresentation = function(a1, a2, a3) -- Line: 77; upvalues: React (val), ItemCardThumbnail (val); types: a1: table, a3: table
        local id, v1, v2, v3
        local v4 = {}

        for i, j in a1 do
            v3 = {
                type = "text",
                text = a3.itemOwned:gsub("{.*}", (tostring(j.ownedCount))),
                colorStyle = a2,
            }
            v1 = {
                presentationSlot = React.createElement(
                    ItemCardThumbnail,
                    {url = j.image}
                ),
                title = j.name,
                priceLineContent = {v3},
            }
            id = j.id
            v2 = table.clone(v1)
            v2.id = id

            table.insert(v4, v2)
        end

        return v4
    end,
    mapUnpurchasableItemsToRowPresentation = function(a1, a2, a3, a4)
        -- Line: 99
        -- upvalues: ItemStatusToItemStatusKey (val), React (val), ItemCardThumbnail (val)
        -- types: a1: table, a2: table
        local id, v1, v2, v3, v4
        local v5 = {}
        local v6 = nil
        local v7 = nil
        local v8, v9, v10 = a2, a3, a4

        for i, j in a1, v6, v7 do
            v1 = v8[ItemStatusToItemStatusKey[j.status]]
            v2 = if j.status ~= Enum.MarketplaceItemPurchaseStatus.Success then v10 else v9
            v3 = {
                presentationSlot = React.createElement(
                    ItemCardThumbnail,
                    {url = j.image}
                ),
                title = j.name,
                priceLineContent = {{type = "text", text = v1, colorStyle = v2}},
            }
            id = j.id
            v4 = table.clone(v3)
            v4.id = id

            table.insert(v5, v4)
        end

        return v5
    end,
}