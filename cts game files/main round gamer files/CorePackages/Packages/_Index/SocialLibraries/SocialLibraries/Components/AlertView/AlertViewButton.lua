-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertView.AlertViewButton
-- Decompile time: 1.04 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local v1 = Roact.PureComponent:extend("AlertViewButton")
v1.defaultProps = {
    LayoutOrder = 0,
    secondary = false,
    Text = "",
    onActivated = function() -- Line: 13
    end,
    Size = UDim2.new(1, 0, 1, 0),
}

function v1.render(a1) -- Line: 18; upvalues: ButtonType (val), Roact (val), Button (val)
    local PrimarySystem = ButtonType.PrimarySystem

    if a1.props.secondary then
        PrimarySystem = ButtonType.Secondary
    end

    return Roact.createElement(
        Button,
        {
            buttonType = PrimarySystem,
            size = a1.props.Size,
            layoutOrder = a1.props.LayoutOrder,
            text = a1.props.Text,
            onActivated = a1.props.onActivated,
        }
    )
end

return v1