-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.PrimaryNavBar.HorizontalContainer
-- Decompile time: 4.11 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Object = (require(Parent_2.LuauPolyfill)).Object
local useStyle = require(Parent.Core.Style.useStyle)
local Constants = require(script.Parent.Constants)

require(script.Parent.Types)

return function(a1, a2)
    -- Line: 22
    -- upvalues: useStyle (val), Roact (val), Constants (val), Object (val)
    -- types: a2: table
    local v1, v2
    local v3 = useStyle()
    local createElement = Roact.createElement
    local v4 = {BackgroundTransparency = 1, LayoutOrder = 1}
    local size = if not a1.size then UDim2.new(1, 0, 1, 0) else a1.size
    v4.Size = size
    v4.AutomaticSize = a1.automaticSize
    local v5 = {}

    if not a1.showRoundedBackground then
        v1 = nil
    else
        local createElement_2 = Roact.createElement
        v2 = {ZIndex = 1}
        local roundedBackgroundSize = a1.roundedBackgroundSize or UDim2.new(1, 0, 1, 0)
        v2.Size = roundedBackgroundSize
        v2.BackgroundTransparency = a1.roundedBackgroundTransparency or 1
        local roundedBackgroundColor = a1.roundedBackgroundColor
            or v3.Theme.BackgroundUIDefault.Color
        v2.BackgroundColor3 = roundedBackgroundColor
        local roundedBackgroundPosition = a1.roundedBackgroundPosition or UDim2.fromOffset(0, 0)
        v2.Position = roundedBackgroundPosition
        v1 = createElement_2(
            "Frame",
            v2,
            {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0.5, 0)}
                ),
            }
        )
    end

    v5.RoundedBackgroundWithTopAlignedToContent = v1
    v5.Overlay = if not a1.showOverlay then
        nil
    else
        Roact.createElement(
            "Frame",
            {
                ZIndex = 3,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundColor3 = v3.Theme.BackgroundUIDefault.Color,
                BackgroundTransparency = Constants.ICON_TAB_PRESSED_TRANSPARENCY,
            },
            {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0.5, 0)}
                ),
            }
        )
    local createElement_6 = Roact.createElement
    v2 = {BackgroundTransparency = 1, LayoutOrder = 2, ZIndex = 2}
    local size_2 = if not a1.size then UDim2.new(1, 0, 1, 0) else a1.size
    v2.Size = size_2
    v2.AutomaticSize = a1.automaticSize
    v5.Content = createElement_6(
        "Frame",
        v2,
        Object.assign(
            {},
            {
                Layout = Roact.createElement(
                    "UIListLayout",
                    Object.assign(
                        {},
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, a1.spacing or 0),
                        }
                    )
                ),
                Padding = if not a1.padding then
                    nil
                else
                    Roact.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, a1.padding.left or 0),
                            PaddingRight = UDim.new(0, a1.padding.right or 0),
                            PaddingTop = UDim.new(0, a1.padding.top or 0),
                            PaddingBottom = UDim.new(0, a1.padding.bottom or 0),
                        }
                    ),
            },
            a2
        )
    )

    return createElement("Frame", v4, v5)
end