-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Components.Menu.FilterMenuOptions
-- Decompile time: 6.43 ms

local Parent = script:FindFirstAncestor("GameFilters").Parent
require(Parent.DiscoveryTypes)

local Foundation = require(Parent.Foundation)
local RadioGroup = Foundation.RadioGroup
local View = Foundation.View
local Badge = Foundation.Badge
local Text = Foundation.Text
local React = require(Parent.React)
local FFlagLuaAppChartsFilterOptionTextTag = (require(Parent.SharedFlags)).FFlagLuaAppChartsFilterOptionTextTag
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 27
    -- upvalues: useTokens (val), React (val), FFlagLuaAppChartsFilterOptionTextTag (val), RadioGroup (val), View (val)
    -- upvalues: Text (val), Badge (val), Foundation (val)
    -- types: a1: table
    local Emphasis, Item, createElement_13, createElement_14, createElement_15, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = useTokens()
    local XXLarge = v9.Padding.XXLarge
    local v10 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, v9.Padding.Medium),
                PaddingBottom = UDim.new(0, v9.Padding.Medium),
            }
        ),
    }
    v10.SizeConstraint = if not FFlagLuaAppChartsFilterOptionTextTag then
        React.createElement(
            "UISizeConstraint",
            {
                MaxSize = a1.containerMaxWidthBinding:map(function(a1) -- Line: 41; upvalues: XXLarge (val); types: a1: number
                    return Vector2.new(a1 - 3 * XXLarge, (1 / 0))
                end),
            }
        )
    else
        nil
    v10.Layout = if not FFlagLuaAppChartsFilterOptionTextTag then
        nil
    else
        React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalFlex = Enum.UIFlexAlignment.Fill,
            }
        )
    local v11 = nil
    local v12 = nil

    for i, j in a1.options, v11, v12 do
        if not FFlagLuaAppChartsFilterOptionTextTag then
            v8 = nil
        else
            v8 = false

            if j.optionContextTag ~= nil then
                v8 = j.optionContextTag ~= ""
            end
        end

        if not FFlagLuaAppChartsFilterOptionTextTag then
            v2 = React.createElement(
                RadioGroup.Item,
                {value = j.optionId, label = j.optionDisplayName}
            )
        else
            createElement_13 = React.createElement
            Item = RadioGroup.Item
            v3 = {value = j.optionId, LayoutOrder = i}
            createElement_14 = React.createElement
            v4 = {}
            createElement_15 = React.createElement
            v6 = {
                LayoutOrder = 1,
                tag = {
                    ["auto-xy content-default gui-object-defaults size-0 text-color-defaults text-defaults text-size-defaults text-title-medium text-truncate-split text-align-x-left text-align-y-center shrink"] = true,
                    ["text-wrap"] = true,
                },
                Text = j.optionDisplayName,
            }
            Emphasis = if a1.selectedOptionId ~= j.optionId then
                v9.Color.Content.Default
            else
                v9.Color.Content.Emphasis
            v6.textStyle = Emphasis
            v4.OptionItem = createElement_15(
                Text,
                v6,
                {
                    SizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MaxSize = Vector2.new(v9.Size.Size_3000 * 3, (1 / 0))}
                    ),
                }
            )
            v5 = v8
                and React.createElement(
                    View,
                    {tag = "auto-xy size-0", LayoutOrder = 2},
                    {
                        Badge = React.createElement(
                            Badge,
                            {
                                variant = Foundation.Enums.BadgeVariant.Neutral,
                                text = j.optionContextTag,
                            }
                        ),
                        SizeConstraint = React.createElement(
                            "UISizeConstraint",
                            {MaxSize = Vector2.new(v9.Size.Size_3000, (1 / 0))}
                        ),
                    }
                )
                or nil
            v4.ContextTag = v5
            v3.label = createElement_14(
                View,
                {tag = "size-0 auto-xy row gap-medium flex-between align-y-center fill"},
                v4
            )
            v2 = createElement_13(Item, v3)
        end

        table.insert(v10, v2)
    end

    if FFlagLuaAppChartsFilterOptionTextTag then
        local createElement_4 = React.createElement
        v12 = {
            BackgroundTransparency = 1,
            LayoutOrder = a1.LayoutOrder,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = a1.Size,
        }
        v7 = {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, XXLarge),
                    PaddingRight = UDim.new(0, XXLarge),
                }
            ),
        }
        local createElement_6 = React.createElement
        v1 = {
            AutomaticCanvasSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            CanvasSize = UDim2.fromScale(0, 0),
            ClipsDescendants = true,
            ElasticBehavior = Enum.ElasticBehavior.Always,
            ScrollBarThickness = 0,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Selectable = false,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromScale(1, 1),
        }
        v1[React.Change.AbsoluteCanvasSize] = a1.onCanvasSizeChanged
        v7.ScrollingFrame = createElement_6(
            "ScrollingFrame",
            v1,
            {
                RadioGroup = React.createElement(
                    RadioGroup.Root,
                    {
                        value = a1.selectedOptionId,
                        onValueChanged = a1.onSelectedOptionChanged,
                    },
                    v10
                ),
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    }
                ),
            }
        )

        return createElement_4("Frame", v12, v7)
    end

    local createElement_9 = React.createElement
    v12 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ScrollBarThickness = 0,
        Selectable = false,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromScale(1, 0),
        ElasticBehavior = Enum.ElasticBehavior.Always,
        LayoutOrder = a1.LayoutOrder,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Size = a1.Size,
    }
    v7 = {}
    local createElement_10 = React.createElement
    v1 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY}

    v1[React.Change.AbsoluteSize] = function(a1_2) -- Line: 162; upvalues: a1 (val)
        a1.onCanvasSizeChanged(a1_2.AbsoluteSize)
    end

    v7.MenuFrame = createElement_10(
        "Frame",
        v1,
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, XXLarge),
                    PaddingRight = UDim.new(0, XXLarge),
                }
            ),
            RadioGroup = React.createElement(
                RadioGroup.Root,
                {value = a1.selectedOptionId, onValueChanged = a1.onSelectedOptionChanged},
                v10
            ),
        }
    )

    return createElement_9("ScrollingFrame", v12, v7)
end