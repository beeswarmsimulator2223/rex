-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.TabRowButton
-- Decompile time: 1.49 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local HighlightHeight = Constants.TabRowFormatting.HighlightHeight
local FrameHeight = Constants.TabRowFormatting.FrameHeight

return function(a1) -- Line: 10; upvalues: Constants (val), Roact (val), FrameHeight (val), HighlightHeight (val)
    local index = a1.index
    local name = a1.name
    local textWidth = a1.textWidth
    local padding = a1.padding
    local isSelected = a1.isSelected
    local layoutOrder = a1.layoutOrder
    local onTabButtonClicked = a1.onTabButtonClicked
    local UnselectedTextTransparency = Constants.TabRowFormatting.UnselectedTextTransparency

    if isSelected then
        UnselectedTextTransparency = Constants.TabRowFormatting.SelectedTextTransparency
    end

    local createElement = Roact.createElement
    local v1 = {
        Text = name,
        TextSize = Constants.DefaultFontSize.TabBar,
        Font = Constants.Font.TabBar,
        TextScaled = false,
        TextTransparency = UnselectedTextTransparency,
        Size = UDim2.new(0, textWidth + padding, 0, FrameHeight),
        AutoButtonColor = false,
        TextColor3 = Constants.Color.Text,
        BackgroundColor3 = Constants.Color.UnselectedGray,
        BorderSizePixel = 0,
        LayoutOrder = layoutOrder,
    }

    v1[Roact.Event.Activated] = function(a1) -- Line: 38; upvalues: onTabButtonClicked (val), index (val)
        onTabButtonClicked(index)
    end

    return createElement(
        "TextButton",
        v1,
        {
            BlueHighlight = isSelected
                and Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, -HighlightHeight),
                        Position = UDim2.new(0, 0, 1, 0),
                        BackgroundColor3 = Constants.Color.HighlightBlue,
                    }
                ),
        }
    )
end