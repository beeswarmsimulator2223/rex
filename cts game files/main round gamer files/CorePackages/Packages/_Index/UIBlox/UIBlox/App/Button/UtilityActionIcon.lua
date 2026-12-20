-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button.UtilityActionIcon
-- Decompile time: 9.24 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Cryo = require(Parent_2.Cryo)
local Foundation = require(Parent_2.Foundation)
local Label = require(Parent.Core.ImageSet.ImageSetComponent).Label
local useStyle = require(Parent.Core.Style.useStyle)

require(Parent.App.ImageSet.ImagesTypes)
require(Parent.App.Style.StyleTypes)

local withHoverTooltip = require(Parent.App.Dialog.TooltipV2.Controllers).withHoverTooltip
local TooltipOrientation = require(Parent.App.Dialog.Tooltip.Enum.TooltipOrientation)
local StateLayer = require(Parent.Core.Control.StateLayer)
local BadgeVariant = require(Parent.App.Indicator.Enum.BadgeVariant)
local migrateBadgeVariant = require(Parent.Utility.migrateBadgeVariant)
local StatusIndicator = Foundation.StatusIndicator
local u70 = {
    disableOutset = false,
    onMedia = false,
    badgeVariant = BadgeVariant.Alert,
    tooltipTarget = CoreGui,
}

return React.forwardRef(function(a1, a2)
    -- Line: 60
    -- upvalues: Cryo (val), u70 (val), useStyle (val), React (val), withHoverTooltip (val), TooltipOrientation (val)
    -- upvalues: StateLayer (val), Label (val), StatusIndicator (val), migrateBadgeVariant (val)
    -- types: a1: table
    local u7 = Cryo.Dictionary.join(u70, a1)
    local anchorPoint = u7.anchorPoint
    local position = u7.position
    local layoutOrder = u7.layoutOrder
    local icon = u7.icon
    local badgeValue = u7.badgeValue
    local badgeVariant = u7.badgeVariant
    local tooltipText = u7.tooltipText
    local tooltipTarget = u7.tooltipTarget
    local disableOutset = u7.disableOutset
    local onMedia = u7.onMedia
    local onActivated = u7.onActivated
    local Tokens = useStyle().Tokens
    local Size_1000 = Tokens.Size.Size_1000
    local Size_900 = Tokens.Size.Size_900
    local White_100 = if not onMedia then
        Tokens.Color.Content.Emphasis
    else
        Tokens.Color.Extended.White.White_100
    local iconColor = if not u7.iconColor then White_100 else u7.iconColor
    local u41 = if not onMedia then "Standard" else "Darken"
    local u45 = Vector2.new(0, 1)
    local u57 = UDim2.new(0.5, Tokens.Size.Size_50, 0.5, -Tokens.Size.Size_50)
    local v1 = {disableOutset, Tokens}
    local u67 = React.useMemo(
        function() -- Line: 86; upvalues: disableOutset (val), Tokens (val)
            if disableOutset then
                return nil
            end

            return {
                top = UDim.new(0, Tokens.Size.Size_100),
                right = UDim.new(0, Tokens.Size.Size_100),
                bottom = UDim.new(0, Tokens.Size.Size_100),
                left = UDim.new(0, Tokens.Size.Size_100),
            }
        end,
        v1
    )
    local v2 = {Size_1000, u67}
    local u77 = React.useMemo(
        function() -- Line: 97; upvalues: Size_1000 (val), u67 (val)
            local v1 = UDim.new(0, Size_1000)

            if u67 then
                return (UDim2.new(v1 + u67.left + u67.right, v1 + u67.top + u67.bottom))
            end

            return (UDim2.new(v1, v1))
        end,
        v2
    )

    return withHoverTooltip(
        {bodyText = tooltipText},
        {
            DisplayOrder = 10,
            disabled = not tooltipText,
            preferredOrientation = TooltipOrientation.Bottom,
            guiTarget = tooltipTarget,
            DEBUG_useTargetDirectly = u7._DEBUG_is_plugin,
        },
        function(a1, a2_2)
            -- Line: 112
            -- upvalues: React (upval), u77 (val), anchorPoint (val), position (val), layoutOrder (val), a2 (val)
            -- upvalues: onMedia (val), Size_1000 (val), Tokens (val), StateLayer (upval), u41 (val), u67 (val)
            -- upvalues: onActivated (val), Label (upval), Size_900 (val), icon (val), iconColor (val), badgeValue (val)
            -- upvalues: StatusIndicator (upval), u57 (val), u45 (val), migrateBadgeVariant (upval), badgeVariant (val)
            -- upvalues: u7 (val)
            local v1
            local createElement = React.createElement
            local v2 = {
                Selectable = false,
                Size = u77,
                AnchorPoint = anchorPoint,
                Position = position,
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = layoutOrder,
                [React.Change.AbsoluteSize] = a1,
                [React.Change.AbsolutePosition] = a1,
                ["ref"] = a2,
            }
            local v3 = {
                Background = if not onMedia then
                    nil
                else
                    React.createElement(
                        "Frame",
                        {
                            Selectable = false,
                            BorderSizePixel = 0,
                            BackgroundTransparency = 0.5,
                            ZIndex = 1,
                            Size = UDim2.fromOffset(Size_1000, Size_1000),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            BackgroundColor3 = Tokens.Color.Extended.Black.Black_100.Color3,
                        },
                        {
                            UICorner = React.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(0, Tokens.Radius.Circle)}
                            ),
                        }
                    ),
                StateLayer = React.createElement(
                    StateLayer,
                    {
                        zIndex = 2,
                        size = UDim2.fromOffset(Size_1000, Size_1000),
                        anchorPoint = Vector2.new(0.5, 0.5),
                        position = UDim2.fromScale(0.5, 0.5),
                        cornerRadius = UDim.new(0, Tokens.Radius.Circle),
                        stateStyle = u41,
                        outset = u67,
                        onStateChanged = a2_2,
                        onActivated = onActivated,
                    }
                ),
            }
            local createElement_5 = React.createElement
            local v4 = {
                Selectable = false,
                BackgroundTransparency = 1,
                ZIndex = 3,
                Size = UDim2.fromOffset(Size_900, Size_900),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = icon,
                ImageColor3 = iconColor.Color3,
                ImageTransparency = iconColor.Transparency,
            }
            local v5 = {}
            local createElement_6 = React.createElement
            local v6 = {CornerRadius = UDim.new(0, Tokens.Radius.Circle)}
            v5.UICorner = createElement_6("UICorner", v6)

            if not badgeValue then
                v1 = nil
            else
                local createElement_7 = React.createElement
                v6 = {
                    Position = u57,
                    AnchorPoint = u45,
                    value = tonumber(badgeValue),
                    variant = migrateBadgeVariant(badgeVariant),
                    max = if not tonumber(badgeValue) then nil else 99,
                }
                v1 = createElement_7(StatusIndicator, v6)
            end

            v5.Badge = v1
            v3.Icon = createElement_5(Label, v4, v5, u7.children)

            return createElement("Frame", v2, v3)
        end
    )
end)