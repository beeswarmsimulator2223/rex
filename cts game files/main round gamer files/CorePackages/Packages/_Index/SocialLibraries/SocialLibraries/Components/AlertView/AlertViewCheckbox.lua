-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertView.AlertViewCheckbox
-- Decompile time: 2.23 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local CheckIcon = require(script.Parent.CheckIcon)
local normalizeFontFace = dependencies.Foundation.Utility.normalizeFontFace
local v1 = Roact.Component:extend("AlertViewCheckbox")
v1.defaultProps = {
    Text = "",
    LayoutOrder = 0,
    checked = false,
    onActivated = function() -- Line: 13
    end,
}

function v1.render(a1) -- Line: 17; upvalues: UIBlox (val), Roact (val), CheckIcon (val), normalizeFontFace (val)
    return UIBlox.Style.withStyle(function(a1_2)
        -- Line: 18
        -- upvalues: Roact (upval), a1 (val), CheckIcon (upval), normalizeFontFace (upval)
        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = a1.props.LayoutOrder,
            Size = UDim2.new(1, 0, 0, 35),
        }
        local v2 = {
            List = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 10),
                }
            ),
            Checkbox = Roact.createElement(
                CheckIcon,
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    checked = a1.props.checked,
                    onActivated = a1.props.onActivated,
                }
            ),
        }
        local createElement_4 = Roact.createElement
        local v3 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.new(0.7, 0, 1, 0),
            Text = a1.props.Text,
        }
        local TextColor3 = a1.props.TextColor3 or a1_2.Theme.TextDefault.Color
        v3.TextColor3 = TextColor3
        local TextSize = a1.props.TextSize
            or a1_2.Font.Body.RelativeSize * a1_2.Font.BaseSize
        v3.TextSize = TextSize
        v3.FontFace = normalizeFontFace(a1.props.Font or a1_2.Font.CaptionSubHeader.Font)
        v3.TextXAlignment = Enum.TextXAlignment.Left
        v2.Label = createElement_4("TextLabel", v3)

        return createElement("Frame", v1, v2)
    end)
end

return v1