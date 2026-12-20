-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.CatalogItemCard.CatalogItemCardSelectedOverlay
-- Decompile time: 10.97 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local UIBlox = require(Parent.UIBlox)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local ItemCardComponents = require(Parent.AvatarExperienceUIKit).ItemCardComponents
local ItemCardIcon = ItemCardComponents.ItemCardIcon
local ItemCardBadge = ItemCardComponents.ItemCardBadge
local Responsive = require(Parent.Responsive)
local useLastInput = Responsive.useLastInput
local useIsSpatial = Responsive.useIsSpatial
local useSelectedOverlayButton = require(script.Parent.useSelectedOverlayButton)
local FFlagAXInventoryDurablesSupport = AvatarExperienceFlags.FFlagAXInventoryDurablesSupport
local FFlagAXFixBadgeStatusConfigOptions = AvatarExperienceFlags.FFlagAXFixBadgeStatusConfigOptions
local FFlagAXShowFaeUpsell = AvatarExperienceFlags.FFlagAXShowFaeUpsell
local FFlagAXMarketplaceItemCardIndicatorStack = AvatarExperienceFlags.FFlagAXMarketplaceItemCardIndicatorStack

local function u48(a1) -- Line: 46; types: a1: table
    local v1 = {{type = "icon", icon = a1.icon}}

    if a1.text then
        table.insert(
            v1,
            {type = "text", text = a1.text}
        )
    end

    return v1
end

return function(a1)
    -- Line: 58
    -- upvalues: useTokens (val), FFlagAXMarketplaceItemCardIndicatorStack (val), useSelectedOverlayButton (val)
    -- upvalues: useLastInput (val), useIsSpatial (val), Responsive (val), React (val), View (val), ItemCardBadge (val)
    -- upvalues: FFlagAXFixBadgeStatusConfigOptions (val), FFlagAXShowFaeUpsell (val), u48 (val)
    -- upvalues: FFlagAXInventoryDurablesSupport (val), ItemCardIcon (val), Button (val), ButtonType (val)
    -- types: a1: table
    local bottomOffset, height, isVisible, v1, v2, v3
    local v4 = useTokens()

    if not FFlagAXMarketplaceItemCardIndicatorStack then
        v1 = useLastInput()
        local v5 = useIsSpatial()
        v2 = false

        if v1 == Responsive.Input.Directional then
            v2 = not v5
        end

        isVisible = not v2
        bottomOffset = v4.Gap.XXSmall
        height = v4.Size.Size_700
    else
        v1 = useSelectedOverlayButton(a1.buttonText ~= nil)
        isVisible = v1.isVisible
        bottomOffset = v1.bottomOffset
        height = v1.height
    end

    local createElement = React.createElement
    v2 = {BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2}
    v2.Size = UDim2.fromScale(1, 1)
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {CornerRadius = UDim.new(0, v4.Radius.Medium)}
    v6.CatalogItemCardSelectedOverlayCornerRadius = createElement_2("UICorner", v7)
    v6.CatalogItemCardSelectedOverlayStroke = if a1.suppressBorder then
        nil
    else
        React.createElement(
            "UIStroke",
            {
                Color = v4.Color.Content.Emphasis.Color3,
                Transparency = v4.Color.Content.Emphasis.Transparency,
                Thickness = v4.Stroke.Standard,
                LineJoinMode = Enum.LineJoinMode.Round,
                [React.Tag] = "data-testid=selection-stroke",
            }
        )

    if not a1.badge then
        v3 = nil
    else
        local v8
        local createElement_4 = React.createElement
        v7 = {
            tag = "padding-top-small padding-left-small",
            Size = UDim2.fromScale(0, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
        }
        local v9 = {}
        local createElement_5 = React.createElement
        local v10 = {displayBorder = true}

        if FFlagAXFixBadgeStatusConfigOptions then
            v8 = u48(a1.badge)
        elseif not FFlagAXShowFaeUpsell then
            v8 = {
                {type = "icon", icon = a1.badge.icon},
                {type = "text", text = a1.badge.text},
            }
        else
            v8 = u48(a1.badge)
        end

        v10.content = v8
        v9.Badge = createElement_5(ItemCardBadge, v10)
        v3 = createElement_4(View, v7, v9)
    end

    v6.CatalogItemCardSelectedOverlayBadge = v3
    v6.CatalogItemCardSelectedOverlayItemStatusIcon = if not FFlagAXInventoryDurablesSupport
        or not a1.itemStatusIcon or a1.badge then
        nil
    else
        React.createElement(
            View,
            {
                tag = "padding-top-small padding-left-small",
                Size = UDim2.fromScale(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
            },
            {
                Icon = React.createElement(
                    ItemCardIcon,
                    {icon = a1.itemStatusIcon}
                ),
            }
        )
    v6.CatalogItemCardSelectedOverlayButton = if not isVisible or not a1.buttonText then
        nil
    else
        React.createElement(
            Button,
            {
                isDisabled = false,
                fontStyle = "CaptionHeader",
                text = a1.buttonText,
                buttonType = ButtonType.PrimarySystem,
                onActivated = a1.onActivated,
                anchorPoint = Vector2.new(0.5, 1),
                position = UDim2.new(0.5, 0, 1, -bottomOffset),
                size = UDim2.new(1, -(v4.Gap.XXSmall * 2), 0, height),
            }
        )

    return createElement("Frame", v2, v6)
end