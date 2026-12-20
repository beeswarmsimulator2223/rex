-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerGrid
-- Decompile time: 3.92 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)
local SectionTitle = require(AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionTitle)
local AssetPickerGridBody = require(script.Parent.AssetPickerGridBody)

require(script.Parent.AssetPickerTile)
require(AvatarExperienceProfilePictureEditor.Utils.getAssetPickerStatus)

local getGridMetrics = require(AvatarExperienceProfilePictureEditor.Utils.getGridMetrics)
local WidgetHeader = AvatarExperienceUIKit.WidgetComponents.WidgetHeader

return function(a1)
    -- Line: 46
    -- upvalues: useTokens (val), useLocalization (val), TextKeys (val), React (val), getGridMetrics (val), View (val)
    -- upvalues: AssetPickerGridBody (val), WidgetHeader (val), SectionTitle (val)
    -- types: a1: table
    local v1 = a1.status or "ready"
    local u4 = useTokens()
    local containerWidth = a1.containerWidth
    local u10 = useLocalization({details = TextKeys.DetailsButton})
    local tileSize = a1.tileSize
    local Medium = u4.Gap.Medium
    local v2 = a1.shimmerTileCount or 30
    local useMemo = React.useMemo
    local v3 = {u10.details}
    local v4 = useMemo(
        function() -- Line: 57; upvalues: u10 (val)
            return {details = u10.details}
        end,
        v3
    )
    local useMemo_2 = React.useMemo
    local v5 = {
        containerWidth,
        tileSize,
        Medium,
        u4.Padding.XLarge,
        u4.Padding.XSmall,
    }
    local v6 = useMemo_2(
        function()
            -- Line: 63
            -- upvalues: getGridMetrics (upval), containerWidth (val), tileSize (val), Medium (val), u4 (val)
            return getGridMetrics({
                containerWidth = containerWidth,
                minTileSize = tileSize,
                gap = Medium,
                horizontalPadding = u4.Padding.XLarge,
                strokeInset = u4.Padding.XSmall,
            })
        end,
        v5
    )
    v3 = a1.title or ""
    v5 = 1
    local v7 = {}

    if a1.bannerComponent then
        v7.Banner = React.createElement(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = v5},
            {Banner = a1.bannerComponent}
        )
        v5 = v5 + 1
    end

    if v1 ~= "ready" or #a1.items > 0 then
        v7.Grid = React.createElement(
            View,
            {tag = "size-full-0 auto-y padding-x-xsmall padding-y-xsmall", LayoutOrder = v5},
            {
                Content = React.createElement(
                    AssetPickerGridBody,
                    {
                        status = v1,
                        items = a1.items,
                        selectedId = a1.selectedId,
                        itemsPerRow = v6.itemsPerRow,
                        gap = Medium,
                        shimmerTileCount = v2,
                        onSelect = a1.onSelect,
                        onDetailsActivated = a1.onDetailsActivated,
                        labels = v4,
                        onRetry = a1.onRetry,
                    }
                ),
            }
        )
        v5 = v5 + 1
    end

    if a1.footerComponent then
        v7.Footer = React.createElement(
            View,
            {tag = "size-full-0 auto-y padding-y-medium", LayoutOrder = v5},
            {Footer = a1.footerComponent}
        )
    end

    local v8 = 1
    local v9 = {}

    if v3 ~= "" then
        v9.Title = React.createElement(
            View,
            {tag = "auto-xy padding-x-xlarge", LayoutOrder = v8},
            {
                Header = if not a1.seeAllCallback then
                    React.createElement(
                        SectionTitle,
                        {title = v3}
                    )
                else
                    React.createElement(
                        WidgetHeader,
                        {titleText = v3, seeAllCallback = a1.seeAllCallback}
                    ),
            }
        )
        v8 = v8 + 1
    end

    v9.Body = React.createElement(
        View,
        {tag = "col gap-small size-full-0 auto-y padding-x-xlarge", LayoutOrder = v8},
        v7
    )

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        v9
    )
end