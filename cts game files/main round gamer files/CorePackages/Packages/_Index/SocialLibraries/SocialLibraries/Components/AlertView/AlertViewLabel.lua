-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertView.AlertViewLabel
-- Decompile time: 2.02 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local normalizeFontFace = dependencies.Foundation.Utility.normalizeFontFace
local v1 = Roact.PureComponent:extend("AlertViewLabel")
v1.defaultProps = {
    BackgroundTransparency = 1,
    Text = "",
    Size = UDim2.new(1, 0, 0, 40),
    TextXAlignment = Enum.TextXAlignment.Center,
}

function v1.render(a1) -- Line: 15; upvalues: UIBlox (val), Roact (val), normalizeFontFace (val)
    return UIBlox.Style.withStyle(function(a1_2)
        -- Line: 16
        -- upvalues: a1 (val), Roact (upval), normalizeFontFace (upval)
        return Roact.createElement(
            "TextLabel",
            {
                TextWrapped = true,
                BackgroundTransparency = a1.props.BackgroundTransparency,
                FontFace = normalizeFontFace(a1.props.Font or a1_2.Font.Body.Font),
                LayoutOrder = a1.props.LayoutOrder,
                Size = a1.props.Size,
                Text = a1.props.Text,
                TextColor3 = a1.props.TextColor3 or a1_2.Theme.TextDefault.Color,
                TextSize = a1.props.TextSize
                    or a1_2.Font.Body.RelativeSize * a1_2.Font.BaseSize,
                TextXAlignment = a1.props.TextXAlignment,
            }
        )
    end)
end

return v1