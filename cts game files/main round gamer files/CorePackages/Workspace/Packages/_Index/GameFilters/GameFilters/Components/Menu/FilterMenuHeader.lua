-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Components.Menu.FilterMenuHeader
-- Decompile time: 2.01 ms

local Parent = script:FindFirstAncestor("GameFilters").Parent
local Foundation = require(Parent.Foundation)
local IconButton = Foundation.IconButton
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local FFlagLuaAppChartsFilterOptionTextTag = (require(Parent.SharedFlags)).FFlagLuaAppChartsFilterOptionTextTag

return function(a1)
    -- Line: 20
    -- upvalues: useTokens (val), Responsive (val), React (val), FFlagLuaAppChartsFilterOptionTextTag (val)
    -- upvalues: normalizeFontFace (val), IconButton (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = Responsive.usePreferredInput() == Responsive.Input.Directional
    local HeadingSmall = v1.Typography.HeadingSmall
    local Emphasis = v1.Color.Content.Emphasis
    local createElement = React.createElement
    local v3 = {
        BackgroundTransparency = 1,
        Size = if not FFlagLuaAppChartsFilterOptionTextTag then UDim2.fromScale(1, 0) else nil,
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.LayoutOrder,
    }

    v3[React.Change.AbsoluteSize] = function(a1_2) -- Line: 32; upvalues: a1 (val)
        a1.onHeightChanged(a1_2.AbsoluteSize.Y)
    end

    return createElement(
        "Frame",
        v3,
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, v1.Padding.Medium),
                    PaddingBottom = UDim.new(0, v1.Padding.Medium),
                    PaddingLeft = UDim.new(0, v1.Padding.XXLarge),
                    PaddingRight = UDim.new(0, v1.Padding.XXLarge),
                }
            ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Title = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    TextWrapped = true,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Text = a1.title,
                    FontFace = normalizeFontFace(HeadingSmall.Font),
                    TextSize = HeadingSmall.FontSize,
                    TextColor3 = Emphasis.Color3,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                }
            ),
            CloseButton = if not v2 then
                React.createElement(
                    IconButton,
                    {
                        LayoutOrder = 2,
                        icon = "icons/navigation/close",
                        size = IconSize.Small,
                        onActivated = a1.onCloseButtonActivated,
                    }
                )
            else
                nil,
        }
    )
end