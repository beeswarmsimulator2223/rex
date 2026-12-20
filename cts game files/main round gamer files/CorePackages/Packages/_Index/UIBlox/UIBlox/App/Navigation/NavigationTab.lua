-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.NavigationTab
-- Decompile time: 19.52 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local Logger = require(Parent_2.Logger)
local ControlState = require(Parent_2.Core.Control.Enum.ControlState)
local StateLayer = require(Parent_2.Core.Control.StateLayer)
local useStyle = require(Parent_2.Core.Style.useStyle)
local Label = require(Parent_2.Core.ImageSet.ImageSetComponent).Label
local NavigationTabLayout = require(Parent_2.App.Navigation.Enum.NavigationTabLayout)

require(Parent_2.App.ImageSet.ImagesTypes)
require(Parent_2.App.Style.StyleTypes)

local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local isBuilderIcon = Foundation.Utility.isBuilderIcon
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local Radius = Foundation.Enums.Radius
local Icon = Foundation.Icon
local Popover = Foundation.Popover
local StatusIndicator = Foundation.StatusIndicator
local Text = Foundation.Text
local View = Foundation.View
local migrateBadgeVariant = require(Parent_2.Utility.migrateBadgeVariant)
local u87 = Vector2.new((1 / 0), (1 / 0))
local u88 = {
    hasLabel = false,
    isChecked = false,
    layout = NavigationTabLayout.Stacked,
    tooltipSide = PopoverSide.Right,
    tooltipAlign = PopoverAlign.Center,
}

local function NavigationTabTooltip(a1)
    -- Line: 111
    -- upvalues: useStyle (val), React (val), Popover (val), Radius (val), View (val), Text (val)
    -- types: a1: table
    local Tokens = useStyle().Tokens
    local createElement = React.createElement
    local Root = Popover.Root
    local v1 = {isOpen = a1.isOpen}
    local v2 = {
        Anchor = React.createElement(
            Popover.Anchor,
            {anchorRef = a1.anchorRef}
        ),
    }
    local createElement_3 = React.createElement
    local Content = Popover.Content
    local v3 = {hasArrow = false, selectionGroup = false, align = a1.align}
    local v4 = {position = a1.side}
    local offset = a1.offset or Tokens.Size.Size_200
    v4.offset = offset
    v3.side = v4
    v3.radius = Radius.Small
    v3.backgroundStyle = Tokens.Inverse.Surface.Surface_0
    v2.Content = createElement_3(
        Content,
        v3,
        React.createElement(
            View,
            {tag = "auto-xy padding-x-small padding-y-xsmall"},
            {
                Title = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-small content-inverse-emphasis",
                        Text = a1.labelText,
                    }
                ),
            }
        )
    )

    return createElement(Root, v1, v2)
end

return (React.forwardRef(function(a1, a2)
    -- Line: 145
    -- upvalues: Cryo (val), u88 (val), useStyle (val), UIBloxConfig (val), NavigationTabLayout (val), React (val)
    -- upvalues: Logger (val), ControlState (val), GetTextSize (val), u87 (val), isBuilderIcon (val), View (val)
    -- upvalues: Icon (val), InputSize (val), Label (val), StatusIndicator (val), migrateBadgeVariant (val)
    -- upvalues: normalizeFontFace (val), StateLayer (val), NavigationTabTooltip (val)
    -- types: a1: table
    local u65, v1, v2, v3, v4
    local u7 = Cryo.Dictionary.join(u88, a1)
    local Tokens = useStyle().Tokens
    local addNavigationTabTooltipAndTruncation = UIBloxConfig.addNavigationTabTooltipAndTruncation

    if addNavigationTabTooltipAndTruncation then
        addNavigationTabTooltipAndTruncation = false

        if u7.layout == NavigationTabLayout.Stacked then
            addNavigationTabTooltipAndTruncation = true

            if u7.width == nil then
                addNavigationTabTooltipAndTruncation = u7.fillWidth == true
            end
        end
    end

    local Scale = if not u7.width then 0 else u7.width.Scale
    local Offset = if not u7.width then 0 else u7.width.Offset
    local u35, u36 = React.useBinding(Vector2.zero)
    local v5 = {addNavigationTabTooltipAndTruncation}
    local v6 = React.useCallback(
        function(a1)
            -- Line: 156
            -- upvalues: u35 (val), addNavigationTabTooltipAndTruncation (val), u36 (val)
            -- types: a1: userdata
            local AbsoluteSize = a1.AbsoluteSize
            local v1 = u35:getValue()

            if if not addNavigationTabTooltipAndTruncation then
                v1 ~= AbsoluteSize
            else
                v1.Y ~= AbsoluteSize.Y then
                u36(AbsoluteSize)
            end
        end,
        v5
    )
    local v7 = {addNavigationTabTooltipAndTruncation, Scale, Offset}
    local v8 = React.useMemo(
        function()
            -- Line: 165
            -- upvalues: u35 (val), addNavigationTabTooltipAndTruncation (val), Scale (val), Offset (val)
            return u35:map(function(a1)
                -- Line: 166
                -- upvalues: addNavigationTabTooltipAndTruncation (upval), Scale (upval), Offset (upval)
                -- types: a1: userdata
                if addNavigationTabTooltipAndTruncation then
                    return UDim2.new(Scale, Offset, 0, a1.Y)
                end

                return UDim2.fromOffset(a1.X, a1.Y)
            end)
        end,
        v7
    )
    v5 = React.useRef(nil)
    v7, u65 = React.useState(false)
    local addNavigationTabTooltipAndTruncation_2 = UIBloxConfig.addNavigationTabTooltipAndTruncation

    if addNavigationTabTooltipAndTruncation_2 then
        addNavigationTabTooltipAndTruncation_2 = u7.enableTooltip

        if addNavigationTabTooltipAndTruncation_2 then
            addNavigationTabTooltipAndTruncation_2 = false

            if u7.layout == NavigationTabLayout.Stacked then
                addNavigationTabTooltipAndTruncation_2 = u7.hasLabel

                if addNavigationTabTooltipAndTruncation_2 then
                    addNavigationTabTooltipAndTruncation_2 = u7.labelText ~= nil
                end
            end
        end
    end

    if UIBloxConfig.addNavigationTabTooltipAndTruncation and u7.enableTooltip then
        if not u7.hasLabel or u7.labelText == nil then
            Logger:warning("NavigationTab enableTooltip requires hasLabel and labelText")
        end
    end

    local u92 = React.useRef(nil)
    local u97 = React.useCallback(
        function() -- Line: 194; upvalues: u92 (val)
            if u92.current then
                task.cancel(u92.current)

                u92.current = nil
            end
        end,
        {}
    )
    local v9 = {u97}

    React.useEffect(
        function() -- Line: 201; upvalues: u97 (val)
            return u97
        end,
        v9
    )

    local useCallback_3 = React.useCallback
    v9 = {
        u7.onStateChanged,
        addNavigationTabTooltipAndTruncation_2,
        u97,
        Tokens.Time.Time_500,
    }
    local v10 = useCallback_3(
        function(a1, a2)
            -- Line: 205
            -- upvalues: u7 (val), addNavigationTabTooltipAndTruncation_2 (val), u97 (val), ControlState (upval)
            -- upvalues: u65 (val), Tokens (val), u92 (val)
            if u7.onStateChanged then
                u7.onStateChanged(a1, a2)
            end

            if not addNavigationTabTooltipAndTruncation_2 then
                return
            end

            u97()

            if a2 ~= ControlState.Hover
                and a2 ~= ControlState.Selected
                and a2 ~= ControlState.SelectedPressed then
                u65(false)
                return
            end

            local u22 = nil
            u22 = task.delay(
                Tokens.Time.Time_500,
                function() -- Line: 226; upvalues: u92 (upval), u22 (ref), u65 (upval)
                    if u92.current ~= u22 then
                        return
                    end

                    u92.current = nil
                    u65(true)
                end
            )
            u92.current = u22
        end,
        v9
    )
    local FontSize = nil

    if u7.labelTypography then
        FontSize = u7.labelTypography.FontSize

        if FontSize ~= nil then
            v2 = FontSize

            if typeof(v2) ~= "number" then
                FontSize = FontSize:getValue()
            end
        end
    end

    local useMemo_2 = React.useMemo
    local v11 = {u7.hasLabel, u7.labelText, u7.labelTypography, FontSize}
    local v12 = useMemo_2(
        function() -- Line: 246; upvalues: u7 (val), GetTextSize (upval), FontSize (ref), u87 (upval)
            if u7.hasLabel and u7.labelText and u7.labelTypography then
                local v1 = GetTextSize(u7.labelText, FontSize, u7.labelTypography.Font, u87)
                return UDim2.new(0, v1.X + 2, 0, v1.Y + 2)
            end

            return nil
        end,
        v11
    )
    v2 = UDim2.fromOffset(Tokens.Size.Size_700, Tokens.Size.Size_700)

    if not u7.renderIcon then
        local iconCheckedImage = if not u7.isChecked then
            u7.iconImage
        else
            if not u7.iconCheckedImage then u7.iconImage else u7.iconCheckedImage
        local Emphasis = if not u7.isChecked then
            Tokens.Color.Content.Default
        else
            Tokens.Color.Content.Emphasis
        local name = nil
        local variant = nil

        if UIBloxConfig.addFoundationNavigationTabIcon then
            if typeof(iconCheckedImage) ~= "string" then
                if typeof(iconCheckedImage) == "table"
                    and iconCheckedImage.name ~= nil
                    and isBuilderIcon(iconCheckedImage.name) then
                    name = iconCheckedImage.name
                    variant = iconCheckedImage.variant
                end
            elseif isBuilderIcon(iconCheckedImage) then
                name = iconCheckedImage
            end
        end

        v1 = if not UIBloxConfig.addFoundationNavigationTabIcon or name == nil then
            React.createElement(
                Label,
                {
                    BackgroundTransparency = 1,
                    Size = v2,
                    Image = iconCheckedImage,
                    ScaleType = Enum.ScaleType.Fit,
                    ImageColor3 = Emphasis.Color3,
                    ImageTransparency = Emphasis.Transparency,
                }
            )
        else
            React.createElement(
                View,
                {tag = "size-0-0 auto-xy padding-xxsmall"},
                {
                    Icon = React.createElement(
                        Icon,
                        {
                            name = name,
                            size = InputSize.Large,
                            variant = variant,
                            style = Emphasis,
                        }
                    ),
                }
            )
    else
        v1 = u7.renderIcon(u7.isChecked)
    end

    if u7.layout == NavigationTabLayout.Stacked and u7.badgeValue ~= nil then
        v1 = React.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 1, Size = v2},
            {
                Icon = v1,
                Badge = React.createElement(
                    StatusIndicator,
                    {
                        Position = UDim2.fromScale(1, 0),
                        AnchorPoint = Vector2.new(0.6, 0.35),
                        value = tonumber(u7.badgeValue),
                        variant = migrateBadgeVariant(u7.badgeVariant),
                        max = if not tonumber(u7.badgeValue) then nil else 99,
                    }
                ),
            }
        )
    end

    v11 = nil

    if u7.hasLabel and u7.labelText then
        local Emphasis_2 = if not u7.isChecked then
            Tokens.Color.Content.Default
        else
            Tokens.Color.Content.Emphasis
        local createElement_6 = React.createElement
        local v13 = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            TextWrapped = false,
            AutomaticSize = if not addNavigationTabTooltipAndTruncation then
                if not v12 then Enum.AutomaticSize.XY else nil
            else
                Enum.AutomaticSize.Y,
        }
        v13.Size = if not addNavigationTabTooltipAndTruncation then v12 else UDim2.fromScale(1, 0)
        v13.TextXAlignment = Enum.TextXAlignment.Center
        v13.TextTruncate = if not addNavigationTabTooltipAndTruncation then
            nil
        else
            Enum.TextTruncate.AtEnd
        v13.Text = u7.labelText
        v13.FontFace = if not u7.labelTypography then
            nil
        else
            normalizeFontFace(u7.labelTypography.Font)
        v13.TextSize = if not u7.labelTypography then nil else u7.labelTypography.FontSize
        v13.LineHeight = if not u7.labelTypography then nil else u7.labelTypography.LineHeight
        v13.TextColor3 = Emphasis_2.Color3
        v13.TextTransparency = Emphasis_2.Transparency
        v11 = createElement_6(
            "TextLabel",
            v13,
            {
                UITextSizeConstraint = if not UIBloxConfig.addNavigationTabTooltipAndTruncation
                    or not u7.labelMaxTextSize then
                    nil
                else
                    React.createElement(
                        "UITextSizeConstraint",
                        {MaxTextSize = u7.labelMaxTextSize}
                    ),
            }
        )
    end

    local v14 = nil
    local v15 = nil

    if u7.layout == NavigationTabLayout.Stacked then
        v15 = UDim.new(0, Tokens.Radius.Medium)
        local Size_1200 = Tokens.Size.Size_1200
        local createElement_8 = React.createElement
        v3 = {
            AutomaticSize = if not addNavigationTabTooltipAndTruncation then
                Enum.AutomaticSize.XY
            else
                Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
        }
        v4 = if not addNavigationTabTooltipAndTruncation then
            UDim2.fromOffset(Size_1200, Size_1200)
        else
            UDim2.new(1, 0, 0, Size_1200)
        v3.Size = v4
        v3.ref = if not UIBloxConfig.addNavigationTabTooltipAndTruncation then nil else v5
        v3[React.Change.AbsoluteSize] = v6
        v14 = createElement_8(
            "Frame",
            v3,
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, Tokens.Size.Size_200),
                        PaddingBottom = UDim.new(0, Tokens.Size.Size_200),
                    }
                ),
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = if not UIBloxConfig.removeStackedNavigationTabIconLabelSpacing then
                            UDim.new(0, Tokens.Size.Size_100)
                        else
                            nil,
                    }
                ),
                Icon = v1,
                Label = v11,
            }
        )
    elseif u7.layout == NavigationTabLayout.Inline then
        v15 = UDim.new(0, Tokens.Size.Size_300)
        local Press = if not u7.isChecked then
            {Transparency = 1}
        else
            Tokens.Color.State.Press
        local createElement_11 = React.createElement
        v3 = {
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = Press.Transparency,
            BackgroundColor3 = Press.Color3,
            Size = UDim2.fromOffset(Tokens.Size.Size_1200, Tokens.Size.Size_1000),
            [React.Change.AbsoluteSize] = v6,
        }
        v4 = {
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, Tokens.Size.Size_100),
                    PaddingBottom = UDim.new(0, Tokens.Size.Size_100),
                    PaddingLeft = UDim.new(0, Tokens.Size.Size_300),
                    PaddingRight = UDim.new(0, Tokens.Size.Size_300),
                }
            ),
        }
        v4.UIListLayout = React.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, Tokens.Size.Size_300),
            }
        )
        v4.UICorner = React.createElement(
            "UICorner",
            {CornerRadius = v15}
        )
        v4.Icon = v1
        v4.Label = v11
        v4.Badge = if u7.badgeValue == nil then
            nil
        else
            React.createElement(
                StatusIndicator,
                {
                    LayoutOrder = 3,
                    value = tonumber(u7.badgeValue),
                    variant = migrateBadgeVariant(u7.badgeVariant),
                    max = if not tonumber(u7.badgeValue) then nil else 99,
                }
            )
        v14 = createElement_11("Frame", v3, v4)
    end

    local createElement_16 = React.createElement
    local v16 = {
        BackgroundTransparency = 1,
        ref = a2,
        Size = v8,
        AnchorPoint = u7.anchorPoint,
        Position = u7.position,
        LayoutOrder = u7.layoutOrder,
    }
    v3 = {}
    v3.UIFlexItem = if not UIBloxConfig.addNavigationTabTooltipAndTruncation
        or u7.layout ~= NavigationTabLayout.Stacked or not u7.fillWidth then
        nil
    else
        React.createElement(
            "UIFlexItem",
            {FlexMode = Enum.UIFlexMode.Fill}
        )
    v3.Contents = v14
    v3.StateLayer = React.createElement(
        StateLayer,
        {
            affordance = "Background",
            zIndex = 10,
            cornerRadius = v15,
            onActivated = u7.onActivated,
            onStateChanged = if not UIBloxConfig.addNavigationTabTooltipAndTruncation then u7.onStateChanged else v10,
        }
    )
    v3.Tooltip = if not UIBloxConfig.addNavigationTabTooltipAndTruncation
        or not addNavigationTabTooltipAndTruncation_2 then
        nil
    else
        React.createElement(
            NavigationTabTooltip,
            {
                isOpen = v7,
                anchorRef = v5,
                labelText = u7.labelText,
                side = u7.tooltipSide,
                align = u7.tooltipAlign,
                offset = u7.tooltipOffset,
            }
        )

    return (createElement_16("Frame", v16, v3))
end))