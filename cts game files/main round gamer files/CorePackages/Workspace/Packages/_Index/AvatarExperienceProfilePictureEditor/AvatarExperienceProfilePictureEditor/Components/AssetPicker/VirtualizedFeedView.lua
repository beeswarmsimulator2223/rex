-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.AssetPicker.VirtualizedFeedView
-- Decompile time: 2.92 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local AssetPickerErrorBody = require(script.Parent.AssetPickerErrorBody)
local AssetPickerTile = require(script.Parent.AssetPickerTile)
local View = Foundation.View
local Loading = Foundation.Loading
local IconSize = Foundation.Enums.IconSize
local VirtualizedFeed = AvatarExperienceUIKit.FeedComponents.VirtualizedFeed

return function(a1)
    -- Line: 36
    -- upvalues: React (val), View (val), AssetPickerTile (val), Loading (val), IconSize (val)
    -- upvalues: AssetPickerErrorBody (val), VirtualizedFeed (val)
    -- types: a1: table
    local v1 = nil

    if a1.isLoadingMore then
        v1 = React.createElement(
            View,
            {tag = "align-x-center size-full-0 auto-y padding-large"},
            {
                Loading = React.createElement(
                    Loading,
                    {size = IconSize.Medium}
                ),
            }
        )
    elseif a1.hasLoadMoreError then
        v1 = React.createElement(
            AssetPickerErrorBody,
            {onRetry = a1.onRetryLoadMore}
        )
    end

    return React.createElement(
        VirtualizedFeed,
        {
            onEndReachedThreshold = 0.5,
            shouldWrapFooter = false,
            data = a1.rows,
            renderItem = function(a1_2)
                -- Line: 37
                -- upvalues: a1 (val), React (upval), View (upval), AssetPickerTile (upval)
                -- types: a1_2: table
                local v1, v2
                local v3 = {}

                for i, j in a1_2.item do
                    v1 = (a1_2.index - 1) * a1.itemsPerRow + i
                    v2 = ("item-%*"):format(j.id)
                    v3[v2] = (React.createElement(
                        View,
                        {
                            tag = "auto-y",
                            Size = UDim2.new(1 / a1.itemsPerRow, 0, 0, 0),
                            LayoutOrder = i,
                            padding = {
                                left = UDim.new(0, a1.gap / 2),
                                right = UDim.new(0, a1.gap / 2),
                            },
                        },
                        {
                            Tile = React.createElement(
                                AssetPickerTile,
                                {
                                    item = j,
                                    selectedId = a1.selectedId,
                                    onSelect = a1.onSelect,
                                    onDetailsActivated = a1.onDetailsActivated,
                                    labels = a1.labels,
                                    layoutOrder = v1,
                                }
                            ),
                        }
                    ))
                end

                return React.createElement(
                    View,
                    {
                        tag = "row align-x-left align-y-top size-full-0 auto-y",
                        LayoutOrder = a1_2.index,
                        padding = {
                            left = UDim.new(0, a1.horizontalPadding - a1.gap / 2),
                            right = UDim.new(0, a1.horizontalPadding - a1.gap / 2),
                            bottom = UDim.new(0, a1.gap),
                        },
                    },
                    v3
                )
            end,
            onContainerWidthChanged = a1.onContainerWidthChanged,
            onEndReached = a1.onEndReached,
            ListHeaderComponent = a1.listHeaderComponent,
            ListFooterComponent = v1 or a1.listFooterComponent,
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromScale(1, 1),
        }
    )
end