-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerTile
-- Decompile time: 2.04 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local View = Foundation.View
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local CatalogItemCard = AvatarExperienceCommon.Components.CatalogItemCard.CatalogItemCard
local ItemCardThumbnail = AvatarExperienceUIKit.ItemCardComponents.ItemCardThumbnail

local function buildPresentationSlot(a1, a2)
    -- Line: 40
    -- upvalues: React (val), Icon (val), IconSize (val), ItemCardThumbnail (val), View (val)
    -- types: a2: string?
    local v1 = nil
    local v2 = false

    if a1 then
        v2 = true
        v1 = React.createElement(
            Icon,
            {name = a1, size = IconSize.Large}
        )
    elseif a2 then
        v1 = React.createElement(
            ItemCardThumbnail,
            {url = a2}
        )
    end

    if v1 == nil then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = {
                ["align-x-center align-y-center size-full padding-small"] = v2,
                ["size-full padding-small"] = not v2,
            },
        },
        {Content = v1}
    )
end

return function(a1)
    -- Line: 73
    -- upvalues: React (val), CatalogItemCard (val), buildPresentationSlot (val)
    -- types: a1: table
    local item = a1.item
    local v1 = item.id == a1.selectedId
    local onDetailsActivated = a1.onDetailsActivated
    local v2 = v1 and onDetailsActivated ~= nil
    local createElement = React.createElement
    local v3 = {
        headerAspectRatio = 1,
        title = item.label,
        presentationSlot = buildPresentationSlot(item.iconName, item.image),
        priceLineContent = item.priceLineContent,
        isSelected = v1,
        onActivated = function() -- Line: 84; upvalues: a1 (val), item (val)
            a1.onSelect(item.id)
        end,
    }
    v3.onOverlayButtonActivated = if not v2 then
        nil
    else
        if not onDetailsActivated then
            nil
        else
            function() -- Line: 88; upvalues: onDetailsActivated (val), item (val)
                onDetailsActivated(item.id)
            end
    v3.overlayButtonText = if not v2 then nil else a1.labels.details
    v3.Size = UDim2.fromScale(1, 0)
    v3.AutomaticSize = Enum.AutomaticSize.Y
    v3.LayoutOrder = a1.layoutOrder

    return createElement(CatalogItemCard, v3)
end