-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerGridBody
-- Decompile time: 1.99 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local Grid = AvatarExperienceUIKit.GridComponents.Grid
local ItemCardThumbnailSkeleton = AvatarExperienceUIKit.ItemCardComponents.ItemCardThumbnailSkeleton
local AssetPickerErrorBody = require(script.Parent.AssetPickerErrorBody)
local AssetPickerTile = require(script.Parent.AssetPickerTile)

require(AvatarExperienceProfilePictureEditor.Utils.getAssetPickerStatus)

local function buildLoadingItems(a1) -- Line: 32; types: a1: number
    local v1 = {}

    for i = 1, a1 do
        table.insert(
            v1,
            {id = "shimmer_" .. i}
        )
    end

    return v1
end

return function(a1)
    -- Line: 42
    -- upvalues: React (val), AssetPickerErrorBody (val), buildLoadingItems (val), View (val)
    -- upvalues: ItemCardThumbnailSkeleton (val), Radius (val), AssetPickerTile (val), Grid (val)
    -- types: a1: table
    local v1

    if a1.status == "error" then
        return React.createElement(
            AssetPickerErrorBody,
            {onRetry = a1.onRetry}
        )
    end

    return React.createElement(
        Grid,
        {
            itemsPerRow = a1.itemsPerRow,
            items = if not (a1.status == "loading") then
                a1.items
            else
                buildLoadingItems(a1.shimmerTileCount),
            gapVertical = a1.gap,
            gapHorizontal = a1.gap,
            getItemId = function(a1) -- Line: 87
                return a1.id
            end,
            renderItem = if not v1 then
                function(a1_2) -- Line: 70; upvalues: React (upval), AssetPickerTile (upval), a1 (val)
                    return React.createElement(
                        AssetPickerTile,
                        {
                            item = a1_2.item,
                            selectedId = a1.selectedId,
                            onSelect = a1.onSelect,
                            onDetailsActivated = a1.onDetailsActivated,
                            labels = a1.labels,
                            layoutOrder = a1_2.index,
                        }
                    )
                end
            else
                function(a1)
                    -- Line: 55
                    -- upvalues: React (upval), View (upval), ItemCardThumbnailSkeleton (upval), Radius (upval)
                    return React.createElement(
                        View,
                        {
                            tag = "size-full-0 auto-y",
                            LayoutOrder = a1.index,
                            aspectRatio = {
                                AspectRatio = 1,
                                AspectType = Enum.AspectType.FitWithinMaxSize,
                                DominantAxis = Enum.DominantAxis.Width,
                            },
                        },
                        {
                            Shimmer = React.createElement(
                                ItemCardThumbnailSkeleton,
                                {radius = Radius.Medium}
                            ),
                        }
                    )
                end,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
    )
end