-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.MenuTile.MenuTile
-- Decompile time: 11.49 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Core = Parent_2.Core
local Parent_3 = Parent_2.Parent
local Otter = require(Parent_3.Otter)
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Cryo = require(Parent_3.Cryo)
local Foundation = require(Parent_3.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local BadgeStates = require(Parent.Indicator.Enum.BadgeStates)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.ImageSet.getIconSize)
local BadgeVariant = require(Parent.Indicator.Enum.BadgeVariant)
local StatusIndicator = Foundation.StatusIndicator
local ControlState = require(Core.Control.Enum.ControlState)
local Interactable = require(Core.Control.Interactable)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local validateImage = require(Core.ImageSet.Validator.validateImage)
local validateColorInfo = require(Parent_2.Core.Style.Validator.validateColorInfo)
local validateFontInfo = require(Parent_2.Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Parent_2.Core.Style.Validator.validateTypographyInfo)
local withStyle = require(Parent_2.Core.Style.withStyle)
local divideTransparency = require(Parent_2.Utility.divideTransparency)
local CursorType = require(Parent.SelectionCursor.CursorType)
local useCursorByType = require(Parent.SelectionCursor.useCursorByType)
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local migrateBadgeVariant = require(Parent_2.Utility.migrateBadgeVariant)
local u109 = UDim.new(0, 12)
local u113 = UDim.new(0, 8)
local u114 = {frequency = 6, dampingRatio = 1}
local u121 = Roact.Component:extend("MenuTile")
u121.defaultProps = {size = UDim2.fromScale(1, 1), styleProps = {}}
u121.validateProps = t.strictInterface({
    size = t.optional(t.UDim2),
    position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.number),
    cursor = t.table,
    badgeValue = t.optional(t.union(t.string, t.number, BadgeStates.isEnumValue)),
    badgeVariant = t.optional(BadgeVariant.isEnumValue),
    icon = t.optional(validateImage),
    title = t.string,
    onActivated = t.callback,
    styleProps = t.optional(
        t.strictInterface({
            iconStyle = t.optional(validateColorInfo),
            iconSize = t.optional(IconSize.isEnumValue),
            titleStyle = t.optional(validateColorInfo),
            titleFont = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
        })
    ),
})

local function withProviders(a1, a2) -- Line: 103; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 104; upvalues: a1 (val), a2 (val)
        return a1(a1_2, nil, a2)
    end)
end

local function getStyleProps(a1, a2) -- Line: 109; upvalues: getIconSize (val), IconSize (val)
    local Theme = a2.Theme
    local Font = a2.Font
    local v1 = if not a1.iconSize then
        getIconSize(IconSize.Large)
    else
        getIconSize(a1.iconSize, a2)
    local v2 = {}
    local iconStyle = a1.iconStyle or Theme.IconDefault
    v2.iconStyle = iconStyle
    v2.iconSize = v1
    local titleStyle = a1.titleStyle or Theme.TextDefault
    v2.titleStyle = titleStyle
    local titleFont = a1.titleFont or Font.SubHeader1
    v2.titleFont = titleFont

    return v2
end

function u121.init(a1) -- Line: 125; upvalues: Roact (val), Otter (val)
    local v1, v2 = Roact.createBinding(1)
    a1.hoverTransparency = v1
    a1.updateHoverTransparency = v2
    a1.hoverTransparencyMotor = Otter.createSingleMotor(1)

    a1.hoverTransparencyMotor:onStep(a1.updateHoverTransparency)

    a1.hoverTransparencyMotor:onComplete(function(a1_2) -- Line: 129; upvalues: a1 (val)
        if a1_2 == 1 then
            a1:setState({showHoverMask = false})
        end
    end)

    a1:setState({backgroundTransparency = 0, iconTransparency = 0, titleTransparency = 0, showHoverMask = false})
end

function u121.render(a1)
    -- Line: 145
    -- upvalues: withProviders (val), getStyleProps (val), GetTextSize (val), ControlState (val), Otter (val)
    -- upvalues: u114 (val), divideTransparency (val), Roact (val), Interactable (val), u109 (val), u113 (val)
    -- upvalues: ImageSetComponent (val), normalizeFontFace (val), StatusIndicator (val), migrateBadgeVariant (val)
    local backgroundTransparency = a1.state.backgroundTransparency
    local iconTransparency = a1.state.iconTransparency
    local titleTransparency = a1.state.titleTransparency
    local badgeValue = a1.props.badgeValue
    local icon = a1.props.icon
    local layoutOrder = a1.props.layoutOrder
    local onActivated = a1.props.onActivated
    local position = a1.props.position
    local size = a1.props.size
    local title = a1.props.title

    return withProviders(
        function(a1_2, a2, a3)
            -- Line: 158
            -- upvalues: getStyleProps (upval), a1 (val), GetTextSize (upval), title (val), ControlState (upval)
            -- upvalues: Otter (upval), u114 (upval), divideTransparency (upval), Roact (upval), Interactable (upval)
            -- upvalues: size (val), position (val), layoutOrder (val), onActivated (val), backgroundTransparency (val)
            -- upvalues: u109 (upval), u113 (upval), icon (val), ImageSetComponent (upval), iconTransparency (val)
            -- upvalues: normalizeFontFace (upval), titleTransparency (val), badgeValue (val), StatusIndicator (upval)
            -- upvalues: migrateBadgeVariant (upval)
            local Theme = a1_2.Theme
            local v1 = getStyleProps(a1.props.styleProps, a1_2)
            local BackgroundUIDefault = Theme.BackgroundUIDefault
            local BackgroundOnHover = Theme.BackgroundOnHover
            local iconStyle = v1.iconStyle
            local iconSize = v1.iconSize
            local titleStyle = v1.titleStyle
            local titleFont = v1.titleFont
            local FontSize = if not titleFont.RelativeSize then
                titleFont.FontSize
            else
                titleFont.RelativeSize * a1_2.Font.BaseSize
            local Y = GetTextSize(title, FontSize, titleFont.Font, Vector2.new(100, FontSize)).Y
            local createElement = Roact.createElement
            local v2 = Interactable
            local v3 = {
                Size = size,
                Position = position,
                BackgroundTransparency = 1,
                SelectionImageObject = a3,
                LayoutOrder = layoutOrder,
                onStateChanged = function(a1_2, a2)
                    -- Line: 179
                    -- upvalues: ControlState (upval), a1 (upval), BackgroundUIDefault (val), iconStyle (val)
                    -- upvalues: titleStyle (val), Otter (upval), BackgroundOnHover (val), u114 (upval)
                    -- upvalues: divideTransparency (upval)
                    if a2 == ControlState.Hover then
                        a1:setState({
                            showHoverMask = true,
                            backgroundTransparency = BackgroundUIDefault.Transparency,
                            iconTransparency = iconStyle.Transparency,
                            titleTransparency = titleStyle.Transparency,
                        })

                        a1.hoverTransparencyMotor:setGoal((Otter.spring(BackgroundOnHover.Transparency, u114)))

                        return
                    end

                    if a2 == ControlState.Default then
                        a1:setState({
                            backgroundTransparency = BackgroundUIDefault.Transparency,
                            iconTransparency = iconStyle.Transparency,
                            titleTransparency = titleStyle.Transparency,
                        })

                        local v1 = u114
                        a1.hoverTransparencyMotor:setGoal((Otter.spring(1, v1)))

                        return
                    end

                    if a2 == ControlState.Pressed then
                        a1:setState({
                            showHoverMask = false,
                            backgroundTransparency = divideTransparency(BackgroundUIDefault.Transparency, 2),
                            iconTransparency = divideTransparency(iconStyle.Transparency, 2),
                            titleTransparency = divideTransparency(titleStyle.Transparency, 2),
                        })

                        a1.hoverTransparencyMotor:setGoal((Otter.instant(1)))
                    end
                end,
                [Roact.Event.Activated] = onActivated,
            }
            local v4 = {}
            local createElement_2 = Roact.createElement
            local v5 = {
                Background = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = 1,
                        BackgroundColor3 = BackgroundUIDefault.Color,
                        BackgroundTransparency = backgroundTransparency,
                        Size = UDim2.fromScale(1, 1),
                    },
                    {
                        RoundedCornerUI = Roact.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, 8)}
                        ),
                    }
                ),
            }
            local showHoverMask = a1.state.showHoverMask
                and Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        BackgroundColor3 = BackgroundOnHover.Color,
                        BackgroundTransparency = a1.hoverTransparency,
                        Size = UDim2.fromScale(1, 1),
                    },
                    {
                        RoundedCornerUI = Roact.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, 8)}
                        ),
                    }
                )
            v5.HoverMask = showHoverMask
            local createElement_7 = Roact.createElement
            local v6 = {BackgroundTransparency = 1, ZIndex = 3, Size = UDim2.fromScale(1, 1)}
            local v7 = {
                IconAndTitleUIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        Padding = u109,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
            }
            local createElement_9 = Roact.createElement
            local v8 = {
                PaddingBottom = u113,
                PaddingLeft = u113,
                PaddingRight = u113,
                PaddingTop = u113 + UDim.new(0, Y),
            }
            v7.IconAndTitleUIPadding = createElement_9("UIPadding", v8)
            v7.Icon = icon
                and Roact.createElement(
                    ImageSetComponent.Label,
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Image = icon,
                        ImageColor3 = iconStyle.Color,
                        ImageTransparency = iconTransparency,
                        Size = UDim2.fromOffset(iconSize, iconSize),
                    }
                )
            v7.Title = title
                and Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        TextWrapped = true,
                        FontFace = normalizeFontFace(titleFont.Font),
                        Size = UDim2.new(1, 0, 0, Y * 2),
                        Text = title,
                        TextColor3 = titleStyle.Color,
                        TextSize = FontSize,
                        TextTransparency = titleTransparency,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextYAlignment = Enum.TextYAlignment.Top,
                    }
                )
            v5.IconAndTitleContainer = createElement_7("Frame", v6, v7)
            local v9 = badgeValue

            if v9 then
                local createElement_12 = Roact.createElement
                v6 = {BackgroundTransparency = 1, ZIndex = 4, Size = UDim2.fromScale(1, 1)}
                v7 = {
                    BadgeUIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            Padding = u109,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                        }
                    ),
                    BadgeUIPadding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingBottom = u113,
                            PaddingLeft = u113,
                            PaddingRight = u113,
                            PaddingTop = u113,
                        }
                    ),
                }
                local createElement_15 = Roact.createElement
                v8 = {
                    value = tonumber(badgeValue),
                    max = if not tonumber(badgeValue) then nil else 99,
                    variant = migrateBadgeVariant(a1.props.badgeVariant),
                }
                v7.Badge = createElement_15(StatusIndicator, v8)
                v9 = createElement_12("Frame", v6, v7)
            end

            v5.BadgeContainer = v9
            v4.MenuTileFrame = createElement_2(
                "Frame",
                {BackgroundTransparency = 1, Size = size},
                v5
            )

            return createElement(v2, v3, v4)
        end,
        a1.props.cursor
    )
end

function u121.willUnmount(a1) -- Line: 311
    if a1.hoverTransparencyMotor then
        a1.hoverTransparencyMotor:destroy()
    end
end

function MenuTileFunctionalWrapper(a1)
    -- Line: 316
    -- upvalues: useCursorByType (val), CursorType (val), Roact (val), u121 (val), Cryo (val)
    return Roact.createElement(
        u121,
        Cryo.Dictionary.join(
            a1,
            {cursor = useCursorByType(CursorType.RoundedRect)}
        )
    )
end

return MenuTileFunctionalWrapper