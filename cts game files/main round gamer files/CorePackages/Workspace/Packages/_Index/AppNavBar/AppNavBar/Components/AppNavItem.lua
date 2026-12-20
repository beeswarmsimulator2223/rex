-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Components.AppNavItem
-- Decompile time: 6.82 ms

local Parent = script.Parent.Parent.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

require(Parent.Foundation)

local UIBlox = require(Parent.UIBlox)
local Localization = require(Parent.Localization)
local SharedFlags = require(Parent.SharedFlags)
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local Input = Responsive.Input
local useStyle = UIBlox.Core.Style.useStyle
local ControlState = UIBlox.Core.Control.Enum.ControlState
local NavigationTab = UIBlox.App.Navigation.NavigationTab
local NavigationTabLayout = UIBlox.App.Navigation.Enum.NavigationTabLayout
local useLocalization = Localization.Hooks.useLocalization
local FFlagShrinkAppNavBar = SharedFlags.FFlagShrinkAppNavBar
local FFlagEnableNavRailTooltipAndTruncation = SharedFlags.FFlagEnableNavRailTooltipAndTruncation

return React.memo(
    function(a1)
        -- Line: 72
        -- upvalues: useStyle (val), useLocalization (val), React (val), ControlState (val)
        -- upvalues: FFlagEnableNavRailTooltipAndTruncation (val), usePreferredInput (val), FFlagShrinkAppNavBar (val)
        -- upvalues: Input (val), NavigationTab (val), NavigationTabLayout (val)
        -- types: a1: table
        local Tokens = useStyle().Tokens
        local u8 = useLocalization({labelText = a1.item.labelText})
        local u13, u14 = React.useState(ControlState.Initialize)
        local v1 = nil

        if FFlagEnableNavRailTooltipAndTruncation then
            v1 = usePreferredInput()
        end

        local CaptionSmall = Tokens.Typography.CaptionSmall
        local v2 = if not FFlagShrinkAppNavBar then
            a1.systemBarLabelTextSizeBinding.default:getBinding()
        else
            nil

        if not FFlagShrinkAppNavBar then
            local useEffect = React.useEffect
            local v3 = {v2, u8.labelText, Tokens}

            useEffect(
                function() -- Line: 87; upvalues: a1 (val), u8 (val), CaptionSmall (val), Tokens (val)
                    a1.systemBarLabelTextSizeBinding.default:setTextToMaxSize(u8.labelText or "", CaptionSmall.Font, Vector2.new(Tokens.Size.Size_1200, Tokens.Size.Size_1200), Tokens.FontSize.FontSize_300)
                end,
                v3
            )
        end

        return React.createElement(
            NavigationTab,
            {
                iconImage = a1.item.iconImage,
                iconCheckedImage = a1.item.iconCheckedImage,
                renderIcon = if not a1.item.renderIcon then
                    nil
                else
                    function(a1_2) -- Line: 103; upvalues: a1 (val), u13 (val); types: a1_2: boolean
                        return a1.item.renderIcon(a1_2, u13)
                    end,
                hasLabel = a1.hasLabel,
                labelText = u8.labelText,
                labelTypography = if not FFlagShrinkAppNavBar then
                    {
                        Font = CaptionSmall.Font,
                        FontSize = v2,
                        LineHeight = CaptionSmall.LineHeight,
                        LetterSpacing = CaptionSmall.LetterSpacing,
                    }
                else
                    Tokens.Typography.CaptionSmall,
                labelMaxTextSize = if not (FFlagEnableNavRailTooltipAndTruncation and v1 == Input.Touch) then
                    nil
                else
                    CaptionSmall.FontSize,
                isChecked = a1.isChecked,
                badgeVariant = a1.item.badgeVariant,
                badgeValue = a1.item.badgeValue,
                layout = NavigationTabLayout.Stacked,
                anchorPoint = if not a1.isCenterPositioned then nil else Vector2.new(0.5, 0.5),
                position = if not a1.isCenterPositioned then nil else UDim2.fromScale(0.5, 0.5),
                onActivated = a1.item.onActivated,
                onStateChanged = if not a1.item.renderIcon then
                    nil
                else
                    function(a1, a2) -- Line: 126; upvalues: u14 (val)
                        u14(a2)
                    end,
                width = if not FFlagEnableNavRailTooltipAndTruncation then nil else a1.width,
                fillWidth = if not FFlagEnableNavRailTooltipAndTruncation then nil else a1.fillWidth,
                enableTooltip = if not FFlagEnableNavRailTooltipAndTruncation then nil else a1.enableTooltip,
                tooltipSide = if not FFlagEnableNavRailTooltipAndTruncation then nil else a1.tooltipSide,
                tooltipAlign = if not FFlagEnableNavRailTooltipAndTruncation then nil else a1.tooltipAlign,
                tooltipOffset = if not FFlagEnableNavRailTooltipAndTruncation then nil else a1.tooltipOffset,
            }
        )
    end,
    function(a1, a2)
        -- Line: 54
        -- upvalues: Cryo (val), FFlagShrinkAppNavBar (val), FFlagEnableNavRailTooltipAndTruncation (val)
        -- types: a1: table, a2: table
        local v1 = Cryo.Dictionary.equals(a1.item, a2.item)

        if v1 then
            if FFlagShrinkAppNavBar then
                v1 = false

                if a1.isChecked == a2.isChecked then
                    v1 = false

                    if a1.isCenterPositioned == a2.isCenterPositioned then
                        v1 = a1.hasLabel == a2.hasLabel
                    end
                end
            else
                v1 = false

                if a1.systemBarLabelTextSizeBinding == a2.systemBarLabelTextSizeBinding then
                    v1 = false

                    if a1.isChecked == a2.isChecked then
                        v1 = false

                        if a1.isCenterPositioned == a2.isCenterPositioned then
                            v1 = a1.hasLabel == a2.hasLabel
                        end
                    end
                end
            end
        end

        if FFlagEnableNavRailTooltipAndTruncation then
            local v2 = v1

            if v2 then
                v2 = false

                if a1.width == a2.width then
                    v2 = false

                    if a1.fillWidth == a2.fillWidth then
                        v2 = false

                        if a1.enableTooltip == a2.enableTooltip then
                            v2 = false

                            if a1.tooltipSide == a2.tooltipSide then
                                v2 = false

                                if a1.tooltipAlign == a2.tooltipAlign then
                                    v2 = a1.tooltipOffset == a2.tooltipOffset
                                end
                            end
                        end
                    end
                end
            end

            v1 = v2
        end

        return v1
    end
)