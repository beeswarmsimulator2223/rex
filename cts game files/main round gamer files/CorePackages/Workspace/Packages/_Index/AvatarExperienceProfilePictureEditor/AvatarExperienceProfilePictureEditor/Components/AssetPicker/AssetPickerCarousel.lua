-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerCarousel
-- Decompile time: 6.09 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local View = Foundation.View
local ScrollView = Foundation.ScrollView
local Visibility = Foundation.Enums.Visibility
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local SectionTitle = require(AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionTitle)
local SectionTitleWithAction = require(AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionTitleWithAction)
local AssetPickerErrorBody = require(script.Parent.AssetPickerErrorBody)
local AssetPickerTile = require(script.Parent.AssetPickerTile)

require(AvatarExperienceProfilePictureEditor.Utils.getAssetPickerStatus)

local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)
local WidgetLayout = AvatarExperienceUIKit.WidgetComponents.WidgetLayout
local ItemCardThumbnailSkeleton = AvatarExperienceUIKit.ItemCardComponents.ItemCardThumbnailSkeleton

return function(a1)
    -- Line: 48
    -- upvalues: useTokens (val), useLocalization (val), TextKeys (val), React (val), View (val), AssetPickerTile (val)
    -- upvalues: AssetPickerErrorBody (val), ItemCardThumbnailSkeleton (val), Radius (val), ScrollView (val)
    -- upvalues: Visibility (val), WidgetLayout (val), SectionTitleWithAction (val), SectionTitle (val)
    -- types: a1: table
    local v1 = a1.status or "ready"
    local v2 = useTokens()
    local u9 = useLocalization({details = TextKeys.DetailsButton})
    local tileSize = a1.tileSize
    local v3 = a1.shimmerTileCount or 8
    local useMemo = React.useMemo
    local v4 = {u9.details}
    local u18 = useMemo(
        function() -- Line: 56; upvalues: u9 (val)
            return {details = u9.details}
        end,
        v4
    )
    local useMemo_2 = React.useMemo
    local v5 = {
        a1.items,
        a1.selectedId,
        tileSize,
        a1.onSelect,
        a1.onDetailsActivated,
        u18,
        a1.trailingCarouselComponent,
    }
    local v6 = useMemo_2(
        function()
            -- Line: 63
            -- upvalues: a1 (val), React (upval), View (upval), tileSize (val), AssetPickerTile (upval), u18 (val)
            local v1
            local v2 = {}

            for i, j in a1.items do
                v1 = "Asset_" .. j.id
                v2[v1] = (React.createElement(
                    View,
                    {
                        tag = "size-full-0 auto-y",
                        Size = UDim2.fromOffset(tileSize, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        LayoutOrder = i,
                    },
                    {
                        Tile = React.createElement(
                            AssetPickerTile,
                            {
                                item = j,
                                selectedId = a1.selectedId,
                                onSelect = a1.onSelect,
                                onDetailsActivated = a1.onDetailsActivated,
                                labels = u18,
                            }
                        ),
                    }
                ))
            end

            if a1.trailingCarouselComponent then
                v2.Trailing = a1.trailingCarouselComponent
            end

            return v2
        end,
        v5
    )
    v4 = a1.title or ""
    v5 = false

    if v1 == "ready" then
        v5 = a1.onTitleActivated ~= nil
    end

    local v7 = 1
    local v8 = {}

    if a1.bannerComponent then
        v8.Banner = React.createElement(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = v7},
            {Banner = a1.bannerComponent}
        )
        v7 = v7 + 1
    end

    if v1 ~= "error" then
        local v9

        if v1 ~= "loading" then
            v9 = v6
        else
            local v10
            v9 = {}

            for i = 1, v3 do
                v10 = "Shimmer_" .. i
                v9[v10] = (React.createElement(
                    ItemCardThumbnailSkeleton,
                    {
                        Size = UDim2.fromOffset(tileSize, tileSize),
                        radius = Radius.Medium,
                        LayoutOrder = i,
                    }
                ))
            end
        end

        local v11 = table.clone(v9)
        v11.CarouselStrokeInset = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, v2.Padding.XSmall),
                PaddingBottom = UDim.new(0, v2.Padding.XSmall),
                PaddingLeft = UDim.new(0, v2.Padding.XSmall),
                PaddingRight = UDim.new(0, v2.Padding.XSmall),
            }
        )
        v8.List = React.createElement(
            ScrollView,
            {
                tag = "size-full-0 auto-y",
                testId = "asset-picker-carousel-scroll",
                LayoutOrder = v7,
                selection = {Selectable = false},
                layout = {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    Padding = UDim.new(0, v2.Gap.Medium),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                },
                scroll = {
                    ScrollingDirection = Enum.ScrollingDirection.X,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    AutomaticCanvasSize = Enum.AutomaticSize.X,
                    CanvasSize = UDim2.fromScale(0, 0),
                    scrollBarVisibility = Visibility.None,
                },
            },
            v11
        )
    else
        v8.Error = React.createElement(
            AssetPickerErrorBody,
            {onRetry = a1.onRetry, layoutOrder = v7}
        )
    end

    return React.createElement(
        WidgetLayout,
        {
            LayoutOrder = a1.layoutOrder,
            padding = {
                left = UDim.new(0, v2.Padding.XLarge),
                right = UDim.new(0, v2.Padding.XLarge),
            },
            headerSlot = if v4 == "" then
                nil
            else
                if not v5 then
                    React.createElement(
                        SectionTitle,
                        {title = v4, leadingIconName = a1.titleLeadingIconName}
                    )
                else
                    React.createElement(
                        SectionTitleWithAction,
                        {
                            variant = "expand",
                            title = v4,
                            leadingIconName = a1.titleLeadingIconName,
                            onActivated = a1.onTitleActivated,
                        }
                    ),
            contentSlot = React.createElement(
                View,
                {tag = "col gap-small size-full-0 auto-y"},
                v8
            ),
        }
    )
end