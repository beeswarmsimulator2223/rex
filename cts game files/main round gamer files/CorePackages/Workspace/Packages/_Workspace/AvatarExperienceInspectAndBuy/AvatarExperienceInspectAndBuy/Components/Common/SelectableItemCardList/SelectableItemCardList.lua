-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.SelectableItemCardList.SelectableItemCardList
-- Decompile time: 5.75 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.AvatarExperienceModel)
require(AvatarExperienceInspectAndBuy.Types)
require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
require(AvatarExperienceInspectAndBuy.Utils.getPriceLineContent)

local SelectableCardRowContainer = require(AvatarExperienceInspectAndBuy.Components.Common.SelectableItemCardRow.SelectableCardRowContainer)
local u32 = {isShopContext = true}

return function(a1)
    -- Line: 59
    -- upvalues: u32 (val), React (val), SelectableCardRowContainer (val), Foundation (val)
    -- types: a1: table
    local rows = a1.rows
    local priceStatusLabels = a1.priceStatusLabels
    local itemSubTypeLabels = a1.itemSubTypeLabels
    local itemCardWidth = a1.itemCardWidth
    local onSelectionChanged = a1.onSelectionChanged
    local priceOptions = a1.priceOptions

    if not priceOptions then
        priceOptions = u32
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "col gap-medium size-full-0 auto-y",
            testId = "SelectableItemCardList",
            LayoutOrder = a1.LayoutOrder,
        },
        (React.useMemo(
            function()
                -- Line: 68
                -- upvalues: rows (val), itemSubTypeLabels (val), priceStatusLabels (val), itemCardWidth (val)
                -- upvalues: onSelectionChanged (val), priceOptions (val), React (upval)
                -- upvalues: SelectableCardRowContainer (upval)
                local v1, v2, v3
                local v4 = {}
                local v5 = nil
                local v6 = nil

                for i, j in rows, v5, v6 do
                    local isEquipped = j.isEquipped
                    v1 = if itemSubTypeLabels == nil then
                        nil
                    else
                        if j.itemData.itemType == nil then
                            nil
                        else
                            itemSubTypeLabels[j.itemData.itemType]
                    v2 = {
                        isSelectionEnabled = true,
                        itemData = j.itemData,
                        priceStatusLabels = priceStatusLabels,
                    }
                    v2.itemSubTypeLabel = if v1 == nil or j.itemData.itemSubType == nil then
                        nil
                    else
                        v1[tostring(j.itemData.itemSubType)]
                    v2.LayoutOrder = i
                    v2.itemCardWidth = itemCardWidth
                    v2.isSelected = isEquipped
                    v2.onSelectionChanged = onSelectionChanged

                    function v2.onItemCardActivated(a1)
                        -- Line: 86
                        -- upvalues: onSelectionChanged (upval), isEquipped (val)
                        onSelectionChanged(a1, not isEquipped)
                    end

                    v2.priceOptions = priceOptions
                    v3 = if not j.itemData
                        or j.itemData.id == nil or j.itemData.itemType == nil then
                        "Row_" .. tostring(i)
                    else
                        "Row_"
                            .. (tostring(j.itemData.id))
                                .. "-" .. tostring(j.itemData.itemType)
                    v4[v3] = (React.createElement(SelectableCardRowContainer, v2))
                end

                return v4
            end,
            {
                rows,
                priceStatusLabels,
                itemSubTypeLabels,
                itemCardWidth,
                onSelectionChanged,
                priceOptions,
            }
        ))
    )
end