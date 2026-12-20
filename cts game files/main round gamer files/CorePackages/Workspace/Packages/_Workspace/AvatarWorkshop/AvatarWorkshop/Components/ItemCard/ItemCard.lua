-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.ItemCard.ItemCard
-- Decompile time: 17.54 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local Image = Foundation.Image
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local Corner = require(AvatarWorkshop.Enums.Corner)
local FFlagAvatarWorkshopCompatibilityWarnings = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local FFlagAXAvatarWorkshopOutfitBackgrounds = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopOutfitBackgrounds)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TileShape = require(AvatarWorkshop.Constants.TileShape)
local u48 = utf8.char(57344)
local SQUARE_ASPECT = TileShape.SQUARE_ASPECT
local TALL_ASPECT = TileShape.TALL_ASPECT
local u51 = {
    [Corner.TopLeft] = "position-top-left anchor-top-left",
    [Corner.TopRight] = "position-top-right anchor-top-right",
    [Corner.BottomLeft] = "position-bottom-left anchor-bottom-left",
    [Corner.BottomRight] = "position-bottom-right anchor-bottom-right",
}

return function(a1)
    -- Line: 69
    -- upvalues: useLocalization (val), u48 (val), TALL_ASPECT (val), SQUARE_ASPECT (val), React (val), Foundation (val)
    -- upvalues: FFlagAvatarWorkshopCompatibilityWarnings (val), u51 (val), IconVariant (val), IconSize (val)
    -- upvalues: StateLayerAffordance (val), Image (val), TileShape (val), FFlagAXAvatarWorkshopOutfitBackgrounds (val)
    -- upvalues: FillBehavior (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = useLocalization({detailsText = "Feature.Avatar.Label.DetailsButton"})
    local username_2 = if not a1.username or not a1.hasVerifiedBadge then
        a1.username
    else
        ("%*%*"):format(a1.username, u48)
    local v5 = if a1.tileShape ~= "Tall" then
        if not a1.vertical then SQUARE_ASPECT else 0.8
    else
        TALL_ASPECT
    local v6 = true

    if a1.title == nil then
        v6 = true

        if username_2 == nil then
            v6 = a1.price ~= nil
        end
    end

    local cornerIcons = a1.cornerIcons
    local v7 = nil

    if cornerIcons then
        local Icon, View, corner, createElement, createElement_2, v8, variant
        v7 = {}
        local v9 = nil
        v3 = nil

        for i, j in cornerIcons, v9, v3 do
            corner = j.corner
            createElement = React.createElement
            View = Foundation.View
            v1 = {}
            v8 = if not FFlagAvatarWorkshopCompatibilityWarnings then
                ("auto-xy padding-xsmall radius-circle bg-over-media-200 %*"):format(u51[j.corner])
            else
                ("auto-xy padding-xsmall %*"):format(u51[j.corner])
            v1.tag = v8
            v1.testId = j.testId
            v8 = {}
            createElement_2 = React.createElement
            Icon = Foundation.Icon
            v2 = {
                tag = if not FFlagAvatarWorkshopCompatibilityWarnings then nil else "content-emphasis",
                name = j.name,
            }
            variant = j.variant or IconVariant.Regular
            v2.variant = variant
            v2.size = IconSize.XSmall
            v8.Icon = createElement_2(Icon, v2)
            v7[corner] = (createElement(View, v1, v8))
        end
    end

    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    v3 = {tag = "size-full"}
    v3.LayoutOrder = a1.LayoutOrder
    local v10 = {}
    local createElement_4 = React.createElement
    local View_3 = Foundation.View
    local v11 = {tag = "col gap-small size-full-0 auto-y", onActivated = a1.onActivated}
    v11.stateLayer = {affordance = StateLayerAffordance.None}
    local v12 = {}
    local createElement_5 = React.createElement
    local v13 = {
        LayoutOrder = 1,
        tag = {["radius-medium clip bg-shift-200"] = true, ["stroke-system-contrast"] = a1.isSelected},
    }
    v13.aspectRatio = {
        AspectRatio = v5,
        AspectType = Enum.AspectType.FitWithinMaxSize,
        DominantAxis = Enum.DominantAxis.Width,
    }
    v13.Size = UDim2.new(1, 0, 0, TileShape.MAX_THUMBNAIL_HEIGHT)
    v13.ScaleType = Enum.ScaleType.Crop
    local backgroundImage = if not FFlagAXAvatarWorkshopOutfitBackgrounds then
        a1.image
    else
        if not a1.backgroundImage then a1.image else a1.backgroundImage
    v13.Image = backgroundImage
    v13.testId = if not FFlagAXAvatarWorkshopOutfitBackgrounds then
        nil
    else
        if not a1.backgroundImage then nil else "--avatar-workshop-itemcard-background"
    local v14 = {
        Foreground = if not FFlagAXAvatarWorkshopOutfitBackgrounds or not a1.backgroundImage then
            nil
        else
            React.createElement(
                Image,
                {
                    tag = "size-full",
                    ZIndex = 0,
                    ScaleType = Enum.ScaleType.Crop,
                    Image = a1.image,
                }
            ),
    }

    if not a1.showDetails then
        v2 = nil
    else
        local createElement_7 = React.createElement
        local View_4 = Foundation.View
        local v15 = {}
        local createElement_8 = React.createElement
        local Button = Foundation.Button
        local v16 = {
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            fillBehavior = FillBehavior.Fill,
            size = InputSize.XSmall,
            text = v4.detailsText,
            variant = ButtonVariant.OverMedia,
        }
        local onDetailsActivated = a1.onDetailsActivated
            or function() -- Line: 161
            end
        v16.onActivated = onDetailsActivated
        v15.DetailsButton = createElement_8(Button, v16)
        v2 = createElement_7(
            View_4,
            {tag = "size-full padding-xxsmall"},
            v15
        )
    end

    v14.DetailsOverlay = v2
    v12.Thumbnail = createElement_5(Image, v13, v14)

    if not v6 then
        v1 = nil
    else
        v1 = React.createElement(
            Foundation.View,
            {tag = "col gap-xsmall size-full-0 auto-y", LayoutOrder = 2},
            {
                Title = if a1.title == nil then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {
                            tag = "size-full-0 auto-y text-title-small text-align-x-left text-truncate-end content-emphasis",
                            LayoutOrder = 1,
                            Text = a1.title,
                        }
                    ),
                Username = if username_2 == nil then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end",
                            LayoutOrder = 2,
                            Text = username_2,
                        }
                    ),
                Price = if a1.price == nil then
                    nil
                else
                    React.createElement(
                        Foundation.View,
                        {tag = "row align-y-center gap-xxsmall size-full-0 auto-y", LayoutOrder = 3},
                        {
                            Icon = React.createElement(
                                Foundation.Icon,
                                {
                                    tag = "content-emphasis",
                                    name = "robux",
                                    LayoutOrder = 1,
                                    size = IconSize.Small,
                                }
                            ),
                            Amount = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "auto-xy padding-x-xsmall text-body-medium text-align-x-left content-emphasis",
                                    LayoutOrder = 2,
                                    Text = tostring(a1.price),
                                }
                            ),
                        }
                    ),
            }
        )
    end

    v12.Content = v1
    v10.Card = createElement_4(View_3, v11, v12)
    v10.CornerIcons = if not cornerIcons or not (#cornerIcons > 0) then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "size-full padding-xsmall", ZIndex = 2},
            v7
        )

    return createElement_3(View_2, v3, v10)
end