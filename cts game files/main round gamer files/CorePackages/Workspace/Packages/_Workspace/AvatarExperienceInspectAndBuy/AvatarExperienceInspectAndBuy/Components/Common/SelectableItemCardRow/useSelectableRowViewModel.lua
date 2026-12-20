-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.SelectableItemCardRow.useSelectableRowViewModel
-- Decompile time: 7.34 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail

require(AvatarExperienceInspectAndBuy.Types)

local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local getItemThumbnailUrl = require(AvatarExperienceInspectAndBuy.Utils.getItemThumbnailUrl)
local getCatalogCardItemType = require(AvatarExperienceInspectAndBuy.Utils.getCatalogCardItemType)
local getPriceLineContent = require(AvatarExperienceInspectAndBuy.Utils.getPriceLineContent)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)

require(script.Parent.SelectableItemCardRowView)

return function(a1)
    -- Line: 38
    -- upvalues: useTokens (val), React (val), getPriceStatus (val), PriceStatus (val), getItemThumbnailUrl (val)
    -- upvalues: ItemCardThumbnail (val), getCatalogCardItemType (val), getPriceLineContent (val)
    -- types: a1: table
    local v1 = useTokens()
    local itemData = a1.itemData
    local itemCardWidth = if not a1.isSelectionEnabled then
        a1.itemCardWidth
    else
        a1.itemCardWidth - (v1.Size.Size_400 + v1.Gap.Medium)
    local v2 = {itemData}
    local v3 = React.useMemo(
        function() -- Line: 46; upvalues: getPriceStatus (upval), itemData (val), PriceStatus (upval)
            return (getPriceStatus(itemData)) == PriceStatus.Owned
        end,
        v2
    )
    local v4 = {itemData}
    local v5 = React.useMemo(
        function() -- Line: 50; upvalues: itemData (val), getItemThumbnailUrl (upval)
            if itemData.id ~= nil and itemData.itemType ~= nil then
                return getItemThumbnailUrl({id = itemData.id, itemType = itemData.itemType})
            end

            return nil
        end,
        v4
    )
    local onItemCardActivated = a1.onItemCardActivated
    local v6 = {itemData, onItemCardActivated}
    v4 = React.useCallback(
        function() -- Line: 58; upvalues: onItemCardActivated (val), itemData (val)
            onItemCardActivated(itemData)
        end,
        v6
    )
    local isSelected = a1.isSelected
    local onSelectionChanged = a1.onSelectionChanged
    local v7 = {itemData, isSelected, onSelectionChanged}
    local v8 = React.useCallback(
        function() -- Line: 65; upvalues: onSelectionChanged (val), itemData (val), isSelected (val)
            onSelectionChanged(itemData, not isSelected)
        end,
        v7
    )

    return {
        cardProps = {
            LayoutOrder = 2,
            title = itemData.name,
            presentationSlot = if not v5 then nil else React.createElement(
                ItemCardThumbnail,
                {url = v5}
            ),
            itemSubType = a1.itemSubTypeLabel,
            itemType = getCatalogCardItemType(itemData.itemRestrictions),
            creator = if not itemData.creator then
                nil
            else
                {
                    name = itemData.creator.creatorName or "",
                    verified = itemData.creator.creatorHasVerifiedBadge,
                },
            priceLineContent = getPriceLineContent(itemData, v1, a1.priceStatusLabels, a1.priceOptions),
            isOwned = v3,
            onActivated = v4,
            headerSize = UDim2.fromOffset(itemCardWidth, itemCardWidth),
            footerAutomaticSize = Enum.AutomaticSize.XY,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        isSelectionEnabled = a1.isSelectionEnabled,
        isSelected = isSelected,
        onSelectionToggled = v8,
        isSelectionDisabled = a1.isSelectionDisabled,
        checkboxSize = a1.checkboxSize,
        LayoutOrder = a1.LayoutOrder,
    }
end